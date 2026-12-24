param(
    [Parameter(Mandatory = $true)][string]$GamePath,
    [string]$SourcePlugins = (Join-Path $PSScriptRoot 'BepInEx\plugins')
)
$ErrorActionPreference = 'Stop'
$tskPlugins = Join-Path $GamePath 'BepInEx\plugins'
if (-not (Test-Path -LiteralPath (Join-Path $tskPlugins 'TSKHook.dll'))) { throw 'Install the original TSKHook first. This package only updates the UI extension.' }
$gameExe = [IO.Path]::GetFullPath((Join-Path $GamePath 'twinkle_starknightsX.exe'))
if (Get-Process -Name 'twinkle_starknightsX' -ErrorAction SilentlyContinue | Where-Object Path -eq $gameExe) {
    throw 'Close the game before updating the UI DLL.'
}
# The original story plugin, shared config, and existing caches belong to this installation.
if ([IO.Path]::GetFullPath($SourcePlugins) -ne [IO.Path]::GetFullPath($tskPlugins)) {
    Copy-Item -LiteralPath (Join-Path $SourcePlugins 'TSKHook.UI.dll') -Destination $tskPlugins -Force
    Copy-Item -LiteralPath (Join-Path $SourcePlugins 'TSKHook.UI') -Destination $tskPlugins -Recurse -Force
}
# The v0.1.8 split tables are now merged into the seven main dictionaries.
# Leave any local edits recoverable, outside the *-translations.json search.
$tskMergedTables = @(
    'acceptance-20260927-translations.json',
    'additional-content-20260915-translations.json',
    'archive-tower-additional-translations.json',
    'awakening-followup-translations.json',
    'awakening-state-translations.json',
    'character-content-20261014-translations.json',
    'character-content-20261023-translations.json',
    'character-content-20261101-translations.json',
    'character-content-20261106-translations.json',
    'character-content-20261121-translations.json',
    'completion-translations.json',
    'current-events-20261121-translations.json',
    'data-translations.json',
    'enemy-content-20261121-translations.json',
    'event-content-20261014-translations.json',
    'event-stage-shop-20261121-translations.json',
    'extended-ui-translations.json',
    'extra-data-translations.json',
    'extra-tower-more-translations.json',
    'extra-tower-translations.json',
    'final-content-20260915-translations.json',
    'final-master-content-20260924-translations.json',
    'followup-20260927-translations.json',
    'followup-content-20260924-translations.json',
    'gacha-confirm-20260922-translations.json',
    'gacha-history-translations.json',
    'gift-history-20260921-translations.json',
    'gift-translations.json',
    'maid-content-20261121-translations.json',
    'mission-translations.json',
    'new-content-20260915-translations.json',
    'new-content-20260923-translations.json',
    'new-content-20260927-translations.json',
    'new-content-20260930-translations.json',
    'new-content-20261006-translations.json',
    'new-content-20261009-r2-translations.json',
    'new-content-20261009-translations.json',
    'new-content-20261010-translations.json',
    'new-content-20261014-translations.json',
    'new-content-20261023-translations.json',
    'new-content-20261024-translations.json',
    'new-content-20261101-translations.json',
    'new-content-20261106-translations.json',
    'profile-card-20261101-translations.json',
    'profile-card-filter-20261107-translations.json',
    'profile-translations.json',
    'purchase-shop-translations.json',
    'regression-content-20260915-translations.json',
    'sara-specific-preview-20261102-translations.json',
    'shop-content-20261015-translations.json',
    'shop-extra-translations.json',
    'shop-gacha-20260927-translations.json',
    'shop-item-translations.json',
    'shop-piece-translations.json',
    'sister-content-20261106-translations.json',
    'sister-content-20261121-translations.json',
    'sister-translations.json',
    'stage-20260927-translations.json',
    'stage-translations.json',
    'story-event-a-translations.json',
    'story-event-b-translations.json',
    'story-main-translations.json',
    'story-unit-20261107-translations.json',
    'tower-clear-20260921-translations.json',
    'tower-ex-20260922-translations.json',
    'tower-mission-20260920-translations.json',
    'ui-captured-completion-translations.json',
    'ui-content-20261121-translations.json',
    'ui-current-stage-shop-20261101-translations.json',
    'ui-final-extra-translations.json',
    'ui-followup-20260927-translations.json',
    'ui-stability-translations.json',
    'upstream-name-fallback-translations.json',
    'voice-ui-translations.json',
    'warehouse-event-translations.json',
    'warehouse-item-translations.json'
)
$tskData = Join-Path $tskPlugins 'TSKHook.UI'
foreach ($name in $tskMergedTables) {
    $old = Join-Path $tskData $name
    if (Test-Path -LiteralPath $old -PathType Leaf) {
        $archive = Join-Path $tskData 'previous-tables'
        New-Item -ItemType Directory -Path $archive -Force | Out-Null
        Move-Item -LiteralPath $old -Destination $archive
    }
}

# Retire only the translated PNGs removed from this release at the user's request.
# Keep other installed images, user files, caches and the original game resources.
$tskRetiredShopSprites = @(
    'btn_exchange_shop_1001.png',
    'btn_exchange_shop_1003.png',
    'btn_exchange_shop_1004.png',
    'btn_exchange_shop_1014.png',
    'btn_exchange_shop_1019.png',
    'btn_exchange_shop_1013.png',
    'btn_exchange_shop_1008.png',
    'btn_exchange_shop_2009.png',
    'btn_exchange_gacha_0015.png',
    'btn_exchange_gacha_0014.png',
    'btn_common_exchange_gacha_0025.png',
    'btn_exchange_event_20461.png',
    'btn_exchange_event_3040.png',
    'btn_exchange_event_0001.png',
    'btn_exchange_gacha_0005.png',
    'btn_exchange_shop_2006.png',
    'btn_exchange_shop_2004.png',
    'btn_exchange_shop_2008.png',
    'btn_exchange_shop_2005.png',
    'btn_exchange_shop_2007.png',
    'btn_exchange_shop_2011.png',
    'btn_exchange_shop_2010.png',
    'product_00986.png',
    's_mission_111.png',
    'm_mission_0111.png',
    'm_event_1118.png',
    'm_mission_0102.png',
    's_mission_112.png',
    'event_logo_3040.png',
    'event_archive_bg_7006.png',
    'event_archive_btn_7006.png',
    'event_archive_bg_7005.png',
    'event_archive_btn_7005.png',
    'event_archive_bg_7002.png',
    'event_archive_btn_7002.png',
    'event_archive_bg_7001.png',
    'event_archive_btn_7001.png',
    'event_archive_bg_7014.png',
    'event_archive_btn_7014.png',
    'event_archive_bg_7007.png',
    'event_archive_btn_7007.png',
    'event_archive_bg_7003.png',
    'event_archive_btn_7003.png',
    'event_archive_bg_7010.png',
    'event_archive_btn_7010.png',
    'event_logo_2046.png',
    'event_logo_8200.png',
    'event_logo_3042.png',
    'login_title_event_3042.png',
    'm_event_3040.png',
    'm_event_8200.png',
    'm_event_7000.png',
    'm_event_20461.png',
    'm_event_13010.png',
    'm_event_3042.png',
    'm_event_7026.png',
    'btn_wepon_picturebook.png',
    'btn_maneuvers.png',
    'btn_belong.png',
    'btn_equip.png',
    'btn_equip_atlas.png',
    'icon_dmm_point.png',
    'btn_chara.png',
    'btn_team.png'
)
$tskInstalledSprites = Join-Path $tskPlugins 'TSKHook.UI\sprites'
foreach ($tskRetiredName in $tskRetiredShopSprites) {
    $tskRetiredPath = Join-Path $tskInstalledSprites $tskRetiredName
    if (Test-Path -LiteralPath $tskRetiredPath -PathType Leaf) {
        Remove-Item -LiteralPath $tskRetiredPath -Force
    }
}
Write-Output 'TSKHook UI updated. Existing TSKHook.dll and config.json were preserved. Restart the game to load the UI DLL.'

