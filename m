From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] morewaita-icon-theme: 48.2 -> 48.3
Date: Wed, 02 Jul 2025 01:45:29 +0000
Message-ID: <421663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421663
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/somepaulo/MoreWaita/compare/v48.2...v48.3
Release Note: https://github.com/somepaulo/MoreWaita/releases/tag/v48.3

tree diff
```diff
diff --git a/dev/fd/63 b/dev/fd/62
--- a/dev/fd/63
+++ b/dev/fd/62
@@ -1,4 +1,4 @@
-/nix/store/ibxc1vmh22zyra00m3mxqinsghwbhbqp-morewaita-icon-theme-48.2
+./result
 ├── share
     ├── icons
         ├── MoreWaita
@@ -54,6 +54,7 @@
             │   │   ├── anytype.svg
             │   │   ├── app.bluebubbles.BlueBubbles.svg
             │   │   ├── app.polychromatic.controller.svg -> polychromatic.svg
+            │   │   ├── app.ytmdesktop.ytmdesktop.svg -> youtube-music.svg
             │   │   ├── app.zen_browser.zen.svg -> zen-browser.svg
             │   │   ├── appflowy.svg
             │   │   ├── appimagekit-OpenRGB.svg -> openrgb.svg
@@ -112,6 +113,8 @@
             │   │   ├── balena-etcher-electron.svg -> etcher.svg
             │   │   ├── bambustudio.svg
             │   │   ├── bashtop.svg -> btop.svg
+            │   │   ├── beeper.svg -> beepertexts.svg
+            │   │   ├── beepertexts.svg
             │   │   ├── betterbird.svg
             │   │   ├── bitwarden.svg
             │   │   ├── bitwig-studio.svg
@@ -147,6 +150,7 @@
             │   │   ├── chat.revolt.RevoltDesktop.svg -> revolt-desktop.svg
             │   │   ├── chat.rocket.RocketChat.svg -> rocketchat.svg
             │   │   ├── chrome-cifhbcnohmdccbgoicgdjpfamggdegmo-Default.svg -> teams.svg
+            │   │   ├── chrome-cinhimbnkkaeohfgghhklpknlkffjgod-Default.svg -> youtube-music.svg
             │   │   ├── chrome-ighkikkfkalojiibipjigpccggljgdff-Default.svg -> google-chrome.svg
             │   │   ├── chromium-browser-privacy.svg -> chromium-browser.svg
             │   │   ├── chromium-browser.svg
@@ -159,6 +163,7 @@
             │   │   ├── clion.svg
             │   │   ├── cmake-gui.svg -> CMakeSetup.svg
             │   │   ├── cmake.svg -> CMakeSetup.svg
+            │   │   ├── cockos-reaper.svg
             │   │   ├── code-oss.svg
             │   │   ├── codeblocks.svg
             │   │   ├── com.abisource.AbiWord.svg -> abiword.svg
@@ -170,6 +175,7 @@
             │   │   ├── com.bitwarden.desktop.svg -> bitwarden.svg
             │   │   ├── com.bitwig.BitwigStudio.svg -> bitwig-studio.svg
             │   │   ├── com.boxy_svg.BoxySVG.svg -> boxy-svg.svg
+            │   │   ├── com.brave.Browser.svg -> brave-desktop.svg
             │   │   ├── com.calibre_ebook.calibre.ebook-edit.svg -> calibre-ebook-edit.svg
             │   │   ├── com.calibre_ebook.calibre.ebook-viewer.svg -> calibre-viewer.svg
             │   │   ├── com.calibre_ebook.calibre.ebook_edit.svg -> calibre-ebook-edit.svg
@@ -238,7 +244,6 @@
             │   │   ├── com.qq.QQ.svg -> qq.svg
             │   │   ├── com.rawtherapee.RawTherapee.svg -> rawtherapee.svg
             │   │   ├── com.sindresorhus.Caprine.svg -> facebook-messenger.svg
-            │   │   ├── com.skype.Client.svg -> skypeforlinux.svg
             │   │   ├── com.slack.Slack.svg -> slack.svg
             │   │   ├── com.spotify.Client.svg -> spotify.svg
             │   │   ├── com.sublimemerge.App.svg -> sublime-merge.svg
@@ -282,6 +287,7 @@
             │   │   ├── dev.pulsar_edit.Pulsar.svg -> pulsar.svg
             │   │   ├── dev.vencord.Vesktop.svg -> vesktop.svg
             │   │   ├── dev.zed.Zed.svg -> zed.svg
+            │   │   ├── devpod.svg
             │   │   ├── discord-canary.svg
             │   │   ├── discord.svg
             │   │   ├── drawio.svg
@@ -334,11 +340,13 @@
             │   │   ├── firewall-applet.svg -> firewall-config.svg
             │   │   ├── firewall-config.svg
             │   │   ├── fish.svg
+            │   │   ├── flameshot.svg
             │   │   ├── fleet.svg
             │   │   ├── flightgear.svg
             │   │   ├── floorp.svg
             │   │   ├── flowblade.svg
             │   │   ├── fm.helio.Worksatation.svg -> helio-workstation.svg
+            │   │   ├── fm.reaper.Reaper.svg -> cockos-reaper.svg
             │   │   ├── foobar2000.svg
             │   │   ├── foot.svg
             │   │   ├── fr.handbrake.ghb.svg
@@ -455,6 +463,7 @@
             │   │   ├── io.github.ra3xdh.qucs_s.svg -> qucs-s.svg
             │   │   ├── io.github.rinigus.OSMScoutServer.svg -> osmscout-server.svg
             │   │   ├── io.github.rinigus.PureMaps.svg -> pure-maps.svg
+            │   │   ├── io.github.ryubing.Ryujinx.svg -> ryujinx.svg
             │   │   ├── io.github.shiftey.Desktop.svg -> github-desktop.svg
             │   │   ├── io.github.spacingbat3.webcord.svg -> webcord.svg
             │   │   ├── io.github.trevorsandy.LPub3D.svg -> lpub3d.svg
@@ -702,6 +711,7 @@
             │   │   ├── localsend.svg
             │   │   ├── logseq.svg
             │   │   ├── lpub3d.svg
+            │   │   ├── luanti.svg -> minetest.svg
             │   │   ├── lunacy.svg
             │   │   ├── lunar-client.svg -> lunarclient.svg
             │   │   ├── lunarclient.svg
@@ -753,7 +763,6 @@
             │   │   ├── mozilla-firefox.svg -> firefox.svg
             │   │   ├── mpv-icon-8bit-64x64.svg -> mpv.svg
             │   │   ├── mpv.svg
-            │   │   ├── ms-skype.svg -> skypeforlinux.svg
             │   │   ├── mscore4portable.svg -> musescore.svg
             │   │   ├── msedge-cifhbcnohmdccbgoicgdjpfamggdegmo-Default.svg -> teams.svg
             │   │   ├── multimedia-volume-control.svg -> pavucontrol.svg
@@ -855,6 +864,7 @@
             │   │   ├── org.electrum.electrum.svg -> electrum.svg
             │   │   ├── org.fdroid.Repomaker.svg
             │   │   ├── org.filezillaproject.Filezilla.svg -> filezilla.svg
+            │   │   ├── org.flameshot.Flameshot.svg -> flameshot.svg
             │   │   ├── org.flightgear.FGCom.svg -> fgcom.svg
             │   │   ├── org.flightgear.FlightGear.svg -> flightgear.svg
             │   │   ├── org.freac.freac.svg -> freac.svg
@@ -865,6 +875,7 @@
             │   │   ├── org.getmonero.Monero.svg -> monero.svg
             │   │   ├── org.gimp.GIMP.svg -> gimp.svg
             │   │   ├── org.gnome.Aisleriot.svg -> gnome-aisleriot.svg
+            │   │   ├── org.gnome.Epiphany.WebApp_d0edcaa68dd928524737c844042dd085d6e2824e.svg -> youtube-music.svg
             │   │   ├── org.gnome.PowerStats.svg
             │   │   ├── org.gnome.Shotwell.svg -> shotwell.svg
             │   │   ├── org.gnome.SoundJuicer.svg -> sound-juicer.svg
@@ -900,6 +911,7 @@
             │   │   ├── org.libreoffice.LibreOffice.writer.svg -> libreoffice-writer.svg
             │   │   ├── org.libretro.RetroArch.svg -> retroarch.svg
             │   │   ├── org.localsend.localsend_app.svg -> localsend.svg
+            │   │   ├── org.luanti.luanti.svg -> minetest.svg
             │   │   ├── org.mixxx.Mixxx.svg -> mixxx.svg
             │   │   ├── org.moson.Pacseek.svg -> pacseek.svg
             │   │   ├── org.moson.pacseek.svg -> pacseek.svg
@@ -1048,14 +1060,13 @@
             │   │   ├── session-desktop.svg
             │   │   ├── setzer.svg
             │   │   ├── sh.cider.Cider.svg -> cider.svg
+            │   │   ├── sh.loft.devpod.svg -> devpod.svg
             │   │   ├── sh.ppy.osu.svg -> osu.svg
             │   │   ├── shotcut.svg
             │   │   ├── shotwell.svg
             │   │   ├── signal-desktop.svg
             │   │   ├── sioyek-icon-linux.svg -> sioyek.svg
             │   │   ├── sioyek.svg
-            │   │   ├── skype.svg -> skypeforlinux.svg
-            │   │   ├── skypeforlinux.svg
             │   │   ├── slack.svg
             │   │   ├── sound-juicer.svg
             │   │   ├── soundconverter.svg
@@ -1127,6 +1138,7 @@
             │   │   ├── texts.svg
             │   │   ├── thunderbird-3.0.svg -> thunderbird.svg
             │   │   ├── thunderbird-bin.svg -> thunderbird.svg
+            │   │   ├── thunderbird-esr.svg -> thunderbird.svg
             │   │   ├── thunderbird-icon.svg -> thunderbird.svg
             │   │   ├── thunderbird-mozilla-build.svg -> thunderbird.svg
             │   │   ├── thunderbird.svg
@@ -1197,6 +1209,8 @@
             │   │   ├── yandex-browser-beta.svg -> yandex-browser.svg
             │   │   ├── yandex-browser.svg
             │   │   ├── yast-scanner.svg -> xsane.svg
+            │   │   ├── youtube-music.svg
+            │   │   ├── ytmdesktop.svg -> youtube-music.svg
             │   │   ├── yuzu.svg
             │   │   ├── zaproxy.svg
             │   │   ├── zathura.svg
@@ -1510,6 +1524,12 @@
             │   │   ├── application-xml.svg
             │   │   ├── application-xslt+xml.svg -> application-xml.svg
             │   │   ├── application-yaml.svg -> application-x-yaml.svg
+            │   │   ├── cockos-reaper-backup.svg
+            │   │   ├── cockos-reaper-document.svg
+            │   │   ├── cockos-reaper-peak.svg
+            │   │   ├── cockos-reaper-template.svg
+            │   │   ├── cockos-reaper-template2.svg
+            │   │   ├── cockos-reaper-theme.svg
             │   │   ├── com.bitwig.BitwigStudio.application-bitwig-clip.svg -> application-x-bitwig-studio.svg
             │   │   ├── com.bitwig.BitwigStudio.application-bitwig-device.svg -> application-x-bitwig-studio.svg
             │   │   ├── com.bitwig.BitwigStudio.application-bitwig-extension.svg -> application-x-bitwig-studio.svg
@@ -1818,6 +1838,8 @@
             │       ├── folder-r.svg
             │       ├── folder-raspberry-pi-legacy.svg
             │       ├── folder-raspberry-pi.svg
+            │       ├── folder-reaper-legacy.svg
+            │       ├── folder-reaper.svg
             │       ├── folder-recent-legacy.svg
             │       ├── folder-recent.svg
             │       ├── folder-redhat-legacy.svg
@@ -1902,6 +1924,7 @@
                 │   ├── anytype-symbolic.svg
                 │   ├── app.bluebubbles.BlueBubbles-symbolic.svg
                 │   ├── app.polychromatic.controller-symbolic.svg -> polychromatic-symbolic.svg
+                │   ├── app.ytmdesktop.ytmdesktop-symbolic.svg -> youtube-music-symbolic.svg
                 │   ├── app.zen_browser.zen-symbolic.svg -> zen-browser-symbolic.svg
                 │   ├── appflowy-symbolic.svg
                 │   ├── appimagekit-OpenRGB-symbolic.svg -> openrgb-symbolic.svg
@@ -1959,6 +1982,8 @@
                 │   ├── avogadro2-symbolic.svg -> avogadro-symbolic.svg
                 │   ├── balena-etcher-electron-symbolic.svg -> etcher-symbolic.svg
                 │   ├── bambustudio-symbolic.svg
+                │   ├── beeper-symbolic.svg -> beepertexts-symbolic.svg
+                │   ├── beepertexts-symbolic.svg
                 │   ├── betterbird-symbolic.svg
                 │   ├── bitwarden-symbolic.svg
                 │   ├── bitwig-studio-symbolic.svg
@@ -1993,6 +2018,7 @@
                 │   ├── chat.revolt.RevoltDesktop-symbolic.svg -> revolt-desktop-symbolic.svg
                 │   ├── chat.rocket.RocketChat-symbolic.svg -> rocketchat-symbolic.svg
                 │   ├── chrome-cifhbcnohmdccbgoicgdjpfamggdegmo-Default-symbolic.svg -> teams-symbolic.svg
+                │   ├── chrome-cinhimbnkkaeohfgghhklpknlkffjgod-Default-symbolic.svg -> youtube-music-symbolic.svg
                 │   ├── chrome-ighkikkfkalojiibipjigpccggljgdff-Default-symbolic.svg -> google-chrome-symbolic.svg
                 │   ├── chromium-browser-privacy-symbolic.svg -> google-chrome-symbolic.svg
                 │   ├── chromium-browser-symbolic.svg -> google-chrome-symbolic.svg
@@ -2006,6 +2032,7 @@
                 │   ├── clion-symbolic.svg
                 │   ├── cmake-gui-symbolic.svg -> CMakeSetup-symbolic.svg
                 │   ├── cmake-symbolic.svg -> CMakeSetup-symbolic.svg
+                │   ├── cockos-reaper-symbolic.svg
                 │   ├── code-oss-symbolic.svg
                 │   ├── codeblocks-symbolic.svg
                 │   ├── com.abisource.AbiWord-symbolic.svg -> abiword-symbolic.svg
@@ -2017,6 +2044,7 @@
                 │   ├── com.bitwarden.desktop-symbolic.svg -> bitwarden-symbolic.svg
                 │   ├── com.bitwig.BitwigStudio-symbolic.svg -> bitwig-studio-symbolic.svg
                 │   ├── com.boxy_svg.BoxySVG-symbolic.svg -> boxy-svg-symbolic.svg
+                │   ├── com.brave.Browser-symbolic.svg -> brave-desktop-symbolic.svg
                 │   ├── com.calibre_ebook.calibre-symbolic.svg -> calibre-symbolic.svg
                 │   ├── com.calibre_ebook.calibre.ebook-edit-symbolic.svg -> calibre-symbolic.svg
                 │   ├── com.calibre_ebook.calibre.ebook-viewer-symbolic.svg -> calibre-symbolic.svg
@@ -2082,7 +2110,6 @@
                 │   ├── com.qq.QQ-symbolic.svg -> qq-symbolic.svg
                 │   ├── com.rawtherapee.RawTherapee-symbolic.svg -> rawtherapee-symbolic.svg
                 │   ├── com.sindresorhus.Caprine-symbolic.svg -> facebook-messenger-symbolic.svg
-                │   ├── com.skype.Client-symbolic.svg -> skypeforlinux-symbolic.svg
                 │   ├── com.slack.Slack-symbolic.svg -> slack-symbolic.svg
                 │   ├── com.spotify.Client-symbolic.svg -> spotify-symbolic.svg
                 │   ├── com.sublimemerge.App-symbolic.svg -> sublime-merge-symbolic.svg
@@ -2125,6 +2152,7 @@
                 │   ├── dev.pulsar_edit.Pulsar-symbolic.svg -> pulsar-symbolic.svg
                 │   ├── dev.vencord.Vesktop-symbolic.svg -> vesktop-symbolic.svg
                 │   ├── dev.zed.Zed-symbolic.svg -> zed-symbolic.svg
+                │   ├── devpod-symbolic.svg
                 │   ├── discord-canary-symbolic.svg -> discord-symbolic.svg
                 │   ├── discord-symbolic.svg
                 │   ├── drawio-symbolic.svg
@@ -2177,11 +2205,13 @@
                 │   ├── firewall-applet-symbolic.svg -> firewall-config-symbolic.svg
                 │   ├── firewall-config-symbolic.svg
                 │   ├── fish-symbolic.svg
+                │   ├── flameshot-symbolic.svg
                 │   ├── fleet-symbolic.svg
                 │   ├── flightgear-symbolic.svg
                 │   ├── floorp-symbolic.svg
                 │   ├── flowblade-symbolic.svg
                 │   ├── fm.helio.Worksatation-symbolic.svg -> helio-workstation-symbolic.svg
+                │   ├── fm.reaper.Reaper-symbolic.svg -> cockos-reaper-symbolic.svg
                 │   ├── foobar2000-symbolic.svg
                 │   ├── foot-symbolic.svg
                 │   ├── fr.handbrake.ghb-symbolic.svg
@@ -2291,6 +2321,7 @@
                 │   ├── io.github.ra3xdh.qucs_s-symbolic.svg -> qucs-s-symbolic.svg
                 │   ├── io.github.rinigus.OSMScoutServer-symbolic.svg -> osmscout-server-symbolic.svg
                 │   ├── io.github.rinigus.PureMaps-symbolic.svg -> pure-maps-symbolic.svg
+                │   ├── io.github.ryubing.Ryujinx-symbolic.svg -> ryujinx-symbolic.svg
                 │   ├── io.github.shiftey.Desktop-symbolic.svg -> github-desktop-symbolic.svg
                 │   ├── io.github.spacingbat3.webcord-symbolic.svg -> webcord-symbolic.svg
                 │   ├── io.github.trevorsandy.LPub3D-symbolic.svg -> lpub3d-symbolic.svg
@@ -2538,6 +2569,7 @@
                 │   ├── localsend-symbolic.svg
                 │   ├── logseq-symbolic.svg
                 │   ├── lpub3d-symbolic.svg
+                │   ├── luanti-symbolic.svg -> minetest-symbolic.svg
                 │   ├── lunacy-symbolic.svg
                 │   ├── lunar-client-symbolic.svg -> lunarclient-symbolic.svg
                 │   ├── lunarclient-symbolic.svg
@@ -2586,7 +2618,6 @@
                 │   ├── monero-gui-symbolic.svg -> monero-symbolic.svg
                 │   ├── monero-symbolic.svg
                 │   ├── mozilla-firefox-symbolic.svg -> firefox-symbolic.svg
-                │   ├── ms-skype-symbolic.svg -> skypeforlinux-symbolic.svg
                 │   ├── mscore4portable-symbolic.svg -> musescore-symbolic.svg
                 │   ├── msedge-cifhbcnohmdccbgoicgdjpfamggdegmo-Default-symbolic.svg -> teams-symbolic.svg
                 │   ├── mumble-symbolic.svg
@@ -2687,6 +2718,7 @@
                 │   ├── org.electrum.electrum-symbolic.svg -> electrum-symbolic.svg
                 │   ├── org.fdroid.Repomaker-symbolic.svg
                 │   ├── org.filezillaproject.Filezilla-symbolic.svg -> filezilla-symbolic.svg
+                │   ├── org.flameshot.Flameshot-symbolic.svg -> flameshot-symbolic.svg
                 │   ├── org.flightgear.FGCom-symbolic.svg -> fgcom-symbolic.svg
                 │   ├── org.flightgear.FlightGear-symbolic.svg -> flightgear-symbolic.svg
                 │   ├── org.freac.freac-symbolic.svg -> freac-symbolic.svg
@@ -2696,6 +2728,7 @@
                 │   ├── org.getmonero.Monero-symbolic.svg -> monero-symbolic.svg
                 │   ├── org.gimp.GIMP-symbolic.svg -> gimp-symbolic.svg
                 │   ├── org.gnome.Aisleriot-symbolic.svg -> gnome-aisleriot-symbolic.svg
+                │   ├── org.gnome.Epiphany.WebApp_d0edcaa68dd928524737c844042dd085d6e2824e-symbolic.svg -> youtube-music-symbolic.svg
                 │   ├── org.gnome.Shotwell-symbolic.svg -> shotwell-symbolic.svg
                 │   ├── org.gnome.SoundJuicer-symbolic.svg -> sound-juicer-symbolic.svg
                 │   ├── org.gnu.emacs-symbolic.svg -> emacs-symbolic.svg
@@ -2729,6 +2762,7 @@
                 │   ├── org.libreoffice.LibreOffice.writer-symbolic.svg -> libreoffice-writer-symbolic.svg
                 │   ├── org.libretro.RetroArch-symbolic.svg -> retroarch-symbolic.svg
                 │   ├── org.localsend.localsend_app-symbolic.svg -> localsend-symbolic.svg
+                │   ├── org.luanti.luanti-symbolic.svg -> minetest-symbolic.svg
                 │   ├── org.mixxx.Mixxx-symbolic.svg -> mixxx-symbolic.svg
                 │   ├── org.moson.Pacseek-symbolic.svg -> pacseek-symbolic.svg
                 │   ├── org.moson.pacseek-symbolic.svg -> pacseek-symbolic.svg
@@ -2873,14 +2907,13 @@
                 │   ├── session-desktop-symbolic.svg
                 │   ├── setzer-symbolic.svg
                 │   ├── sh.cider.Cider-symbolic.svg -> cider-symbolic.svg
+                │   ├── sh.loft.devpod-symbolic.svg -> devpod-symbolic.svg
                 │   ├── sh.ppy.osu-symbolic.svg -> osu-symbolic.svg
                 │   ├── shotcut-symbolic.svg
                 │   ├── shotwell-symbolic.svg
                 │   ├── signal-desktop-symbolic.svg
                 │   ├── sioyek-icon-linux-symbolic.svg -> sioyek-symbolic.svg
                 │   ├── sioyek-symbolic.svg
-                │   ├── skype-symbolic.svg -> skypeforlinux-symbolic.svg
-                │   ├── skypeforlinux-symbolic.svg
                 │   ├── slack-symbolic.svg
                 │   ├── sound-juicer-symbolic.svg
                 │   ├── soundconverter-symbolic.svg
@@ -2952,6 +2985,7 @@
                 │   ├── texts-symbolic.svg
                 │   ├── thunderbird-3.0-symbolic.svg -> thunderbird-symbolic.svg
                 │   ├── thunderbird-bin-symbolic.svg -> thunderbird-symbolic.svg
+                │   ├── thunderbird-esr-symbolic.svg -> thunderbird-symbolic.svg
                 │   ├── thunderbird-icon-symbolic.svg -> thunderbird-symbolic.svg
                 │   ├── thunderbird-mozilla-buld-symbolic.svg -> thunderbird-symbolic.svg
                 │   ├── thunderbird-symbolic.svg
@@ -3021,6 +3055,8 @@
                 │   ├── yandex-browser-beta-symbolic.svg -> yandex-browser-symbolic.svg
                 │   ├── yandex-browser-symbolic.svg
                 │   ├── yast-scanner-symbolic.svg -> xsane-symbolic.svg
+                │   ├── youtube-music-symbolic.svg
+                │   ├── ytmdesktop-symbolic.svg -> youtube-music-symbolic.svg
                 │   ├── yuzu-symbolic.svg
                 │   ├── zaproxy-symbolic.svg
                 │   ├── zathura-symbolic.svg
@@ -3164,6 +3200,8 @@
                 │   ├── folder-r-symbolic.svg
                 │   ├── folder-raspberry-pi-legacy-symbolic.svg -> folder-raspberry-pi-symbolic.svg
                 │   ├── folder-raspberry-pi-symbolic.svg
+                │   ├── folder-reaper-legacy-symbolic.svg -> folder-reaper-symbolic.svg
+                │   ├── folder-reaper-symbolic.svg
                 │   ├── folder-recent-legacy-symbolic.svg -> folder-recent-symbolic.svg
                 │   ├── folder-recent-symbolic.svg
                 │   ├── folder-redhat-legacy-symbolic.svg -> folder-redhat-symbolic.svg
@@ -3207,6 +3245,7 @@
                     ├── TeamViewer-indicator.svg
                     ├── Zoom-indicator.svg
                     ├── bitwarden-tray.svg
+                    ├── checkmark.svg
                     ├── com.protonvpn.www.state-connected.svg -> protonvpngui-connected.svg
                     ├── com.protonvpn.www.state-disconnected.svg -> protonvpngui-disconnected.svg
                     ├── com.protonvpn.www.state-error.svg -> protonvpngui-no-network.svg
@@ -3231,18 +3270,6 @@
                     ├── protonvpngui-connected.svg
                     ├── protonvpngui-disconnected.svg
                     ├── protonvpngui-no-network.svg
-                    ├── skype-indicator.svg
-                    ├── skype-status-away-notification.svg
-                    ├── skype-status-away.svg
-                    ├── skype-status-connected-notification.svg
-                    ├── skype-status-connecting-0.svg
-                    ├── skype-status-connecting-1.svg
-                    ├── skype-status-disturb-notification.svg
-                    ├── skype-status-disturb.svg
-                    ├── skype-status-hidden-notification.svg
-                    ├── skype-status-hidden.svg
-                    ├── skype-status-offline-notification.svg
-                    ├── skype-status-offline.svg
                     ├── strawberry-panel.svg
                     ├── user-available.svg
                     ├── user-away.svg
@@ -3253,4 +3280,4 @@
                     ├── user-status-pending.svg
                     ├── vlc-panel.svg
 
-15 directories, 3239 files
+15 directories, 3266 files

```
## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [Nixpkgs 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes/rl-2511.section.md) (or backporting [25.05](https://github.com/NixOS/nixpkgs/blob/master/doc/manual/release-notes/rl-2505.section.md) Nixpkgs Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
- [NixOS 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2511.section.md) (or backporting [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) NixOS Release notes)
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other contributing documentation in corresponding paths.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/421663
base-commit: c7a1d6d6f928b1c2d768b81c7fdea1cf1c405f0a
