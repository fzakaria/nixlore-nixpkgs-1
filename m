From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot sign into plex-desktop - version `Qt_6.7' not found
Date: Wed, 18 Sep 2024 15:23:39 +0000
Message-ID: <342824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342824
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When attempting to sign into Plex, clicking 'Sign In' does not open a browser window, and will eventually time-out stating Plex services is under maintenance. Launching plex-desktop from the terminal and clicking 'Sign In' will produce several Qt_6.7 not found errors.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open plex-desktop
2. Click 'Sign In' on the top toolbar
3. Click 'Sign In' in the middle of the page

### Expected behavior
A browser window should open allowing you to sign in and authenticate the client.

### Additional context
```
kde-open: /nix/store/j8rcivjrf246kf8aqy72l93rk4x2zlp4-plex-desktop-1.96.0/lib/libQt6Core.so.6: version `Qt_6.7' not found (required by kde-open)
kde-open: /nix/store/j8rcivjrf246kf8aqy72l93rk4x2zlp4-plex-desktop-1.96.0/lib/libQt6Core.so.6: version `Qt_6.7' not found (required by /nix/store/jyhngzvyh184a1mz9qnkfgmm6xnc57r9-kio-6.5.0/lib/libKF6KIOWidgets.so.6)
kde-open: /nix/store/j8rcivjrf246kf8aqy72l93rk4x2zlp4-plex-desktop-1.96.0/lib/libQt6Core.so.6: version `Qt_6.7' not found (required by /nix/store/jyhngzvyh184a1mz9qnkfgmm6xnc57r9-kio-6.5.0/lib/libKF6KIOGui.so.6)
kde-open: /nix/store/j8rcivjrf246kf8aqy72l93rk4x2zlp4-plex-desktop-1.96.0/lib/libQt6Core.so.6: version `Qt_6.7' not found (required by /nix/store/jyhngzvyh184a1mz9qnkfgmm6xnc57r9-kio-6.5.0/lib/libKF6KIOCore.so.6)
kde-open: /nix/store/j8rcivjrf246kf8aqy72l93rk4x2zlp4-plex-desktop-1.96.0/lib/libQt6Core.so.6: version `Qt_6.7' not found (required by /nix/store/galpxixk7pnmhqvx849sq7d15nqillsb-kjobwidgets-6.5.0/lib/libKF6JobWidgets.so.6)
kde-open: /nix/store/j8rcivjrf246kf8aqy72l93rk4x2zlp4-plex-desktop-1.96.0/lib/libQt6Core.so.6: version `Qt_6.7' not found (required by /nix/store/nsdrdlppxmxr5glki7fr75pxgqx7gs7c-kservice-6.5.0/lib/libKF6Service.so.6)
kde-open: /nix/store/j8rcivjrf246kf8aqy72l93rk4x2zlp4-plex-desktop-1.96.0/lib/libQt6Core.so.6: version `Qt_6.7' not found (required by /nix/store/s313hwm97f7kbbjwibbr7fvjvwxs0iyp-solid-6.5.0/lib/libKF6Solid.so.6)
kde-open: /nix/store/j8rcivjrf246kf8aqy72l93rk4x2zlp4-plex-desktop-1.96.0/lib/libQt6Core.so.6: version `Qt_6.7' not found (required by /nix/store/2rhhabdzhblpn924689bxr8z32nwaql6-kcompletion-6.5.0/lib/libKF6Completion.so.6)
kde-open: /nix/store/j8rcivjrf246kf8aqy72l93rk4x2zlp4-plex-desktop-1.96.0/lib/libQt6Core.so.6: version `Qt_6.7' not found (required by /nix/store/90lmci2vgcxx9x891036y3aw0mavfq8m-kcoreaddons-6.5.0/lib/libKF6CoreAddons.so.6)
kde-open: /nix/store/j8rcivjrf246kf8aqy72l93rk4x2zlp4-plex-desktop-1.96.0/lib/libQt6Core.so.6: version `Qt_6.7' not found (required by /nix/store/b5h2xzjigb70fpp2s69zmkb5iqkxpasw-kwidgetsaddons-6.5.0/lib/libKF6WidgetsAddons.so.6)
kde-open: /nix/store/j8rcivjrf246kf8aqy72l93rk4x2zlp4-plex-desktop-1.96.0/lib/libQt6Core.so.6: version `Qt_6.7' not found (required by /nix/store/a1l68z7vpmmabknh5kmw9vyv89crc58q-ki18n-6.5.0/lib/libKF6I18n.so.6)
kde-open: /nix/store/j8rcivjrf246kf8aqy72l93rk4x2zlp4-plex-desktop-1.96.0/lib/libQt6Core.so.6: version `Qt_6.7' not found (required by /nix/store/pgpr84fqhwk06q22lx67hz88simwxayh-kconfig-6.5.0/lib/libKF6ConfigCore.so.6)
kde-open: /nix/store/j8rcivjrf246kf8aqy72l93rk4x2zlp4-plex-desktop-1.96.0/lib/libQt6Core.so.6: version `Qt_6.7' not found (required by /nix/store/82n7plcl529pfa8ymv0gpybzx5d9zd6b-qtbase-6.7.2/lib/libQt6Concurrent.so.6)
kde-open: /nix/store/j8rcivjrf246kf8aqy72l93rk4x2zlp4-plex-desktop-1.96.0/lib/libQt6Core.so.6: version `Qt_6.7' not found (required by /nix/store/xghqcdsac5m8fi786yvkghp3azwkbfri-kiconthemes-6.5.0/lib/libKF6IconWidgets.so.6)
kde-open: /nix/store/j8rcivjrf246kf8aqy72l93rk4x2zlp4-plex-desktop-1.96.0/lib/libQt6Core.so.6: version `Qt_6.7' not found (required by /nix/store/4j2fpx1nsxxn6931mra4hxwn649bbsxq-kwindowsystem-6.5.0/lib/libKF6WindowSystem.so.6)
kde-open: /nix/store/j8rcivjrf246kf8aqy72l93rk4x2zlp4-plex-desktop-1.96.0/lib/libQt6Core.so.6: version `Qt_6.7' not found (required by /nix/store/xghqcdsac5m8fi786yvkghp3azwkbfri-kiconthemes-6.5.0/lib/libKF6IconThemes.so.6)
kde-open: /nix/store/j8rcivjrf246kf8aqy72l93rk4x2zlp4-plex-desktop-1.96.0/lib/libQt6Core.so.6: version `Qt_6.7' not found (required by /nix/store/my40nc2a2xmjfphwyg254xq3gh064lxs-kcolorscheme-6.5.0/lib/libKF6ColorScheme.so.6)
kde-open: /nix/store/j8rcivjrf246kf8aqy72l93rk4x2zlp4-plex-desktop-1.96.0/lib/libQt6Core.so.6: version `Qt_6.7' not found (required by /nix/store/pgpr84fqhwk06q22lx67hz88simwxayh-kconfig-6.5.0/lib/libKF6ConfigGui.so.6)
kde-open: /nix/store/j8rcivjrf246kf8aqy72l93rk4x2zlp4-plex-desktop-1.96.0/lib/libQt6Core.so.6: version `Qt_6.7' not found (required by /nix/store/apls65wkhmcq45jx009ildpyzs8g08yv-kguiaddons-6.5.0/lib/libKF6GuiAddons.so.6)
kde-open: /nix/store/j8rcivjrf246kf8aqy72l93rk4x2zlp4-plex-desktop-1.96.0/lib/libQt6Core.so.6: version `Qt_6.7' not found (required by /nix/store/w86srhdkinlp6wm99szzw48psjh7f9gc-kcrash-6.5.0/lib/libKF6Crash.so.6)
kde-open: /nix/store/j8rcivjrf246kf8aqy72l93rk4x2zlp4-plex-desktop-1.96.0/lib/libQt6Core.so.6: version `Qt_6.7' not found (required by /nix/store/q45dx9bvj810mqr9jvglrnkrkspgyqj0-kauth-6.5.0/lib/libKF6AuthCore.so.6)
kde-open: /nix/store/j8rcivjrf246kf8aqy72l93rk4x2zlp4-plex-desktop-1.96.0/lib/libQt6Core.so.6: version `Qt_6.7' not found (required by /nix/store/82n7plcl529pfa8ymv0gpybzx5d9zd6b-qtbase-6.7.2/lib/libQt6Xml.so.6)
kde-open: /nix/store/j8rcivjrf246kf8aqy72l93rk4x2zlp4-plex-desktop-1.96.0/lib/libQt6Core.so.6: version `Qt_6.7' not found (required by /nix/store/jxsi6nhvnskj0zis0pjc48i57mgi8rla-knotifications-6.5.0/lib/libKF6Notifications.so.6)
kde-open: /nix/store/j8rcivjrf246kf8aqy72l93rk4x2zlp4-plex-desktop-1.96.0/lib/libQt6Core.so.6: version `Qt_6.7' not found (required by /nix/store/2vrdas1s55zzzqvzlnnf3lsf76cawlmh-kcodecs-6.5.0/lib/libKF6Codecs.so.6)
kde-open: /nix/store/j8rcivjrf246kf8aqy72l93rk4x2zlp4-plex-desktop-1.96.0/lib/libQt6Core.so.6: version `Qt_6.7' not found (required by /nix/store/ai4n1742ykiif5yrwlln6lk2nshjla3j-kconfigwidgets-6.5.0/lib/libKF6ConfigWidgets.so.6)
kde-open: /nix/store/j8rcivjrf246kf8aqy72l93rk4x2zlp4-plex-desktop-1.96.0/lib/libQt6Core.so.6: version `Qt_6.7' not found (required by /nix/store/q9qqw4gxdzhwh97ijm9k1cwv69lk0x8v-karchive-6.5.0/lib/libKF6Archive.so.6)
kde-open: /nix/store/j8rcivjrf246kf8aqy72l93rk4x2zlp4-plex-desktop-1.96.0/lib/libQt6Core.so.6: version `Qt_6.7' not found (required by /nix/store/ibmnrxw9mzr61m38br3ry26y8d5zdbv3-breeze-icons-6.5.0/lib/libKF6BreezeIcons.so.6)
```
### Notify maintainers
No active maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.9-cachyos, NixOS, 24.11 (Vicuna), 24.11.20240910.1355a0c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/qpg5mwsind2hy35b9vpk6mx4jimnypw0-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/342824
