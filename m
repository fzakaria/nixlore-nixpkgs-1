From: "x123" <x123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nordic
Date: Sun, 09 Feb 2025 07:47:24 +0000
Message-ID: <380553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380553
X-GitHub-Login: x123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

Updated nixpkgs to latest and attempt to nixos-rebuild switch.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/287911756

### Relevant log output

```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/ivl0280xd0azrhjwxvch7ixqaxbwrr1b-Nordic
unpacking source archive /nix/store/jx5hhdq5c9ckr8xqhz2mwc64w2h9biz0-Nordic-standard-buttons
unpacking source archive /nix/store/df2liv4mmh04gav5bx1s18dwl07d3yhf-Nordic-darker
unpacking source archive /nix/store/5la03anqz9p36fk6nj6fqinw81ds44z0-Nordic-darker-standard-buttons
unpacking source archive /nix/store/v63p7mdy71533jj0gv45a3ad1wgwhcgy-Nordic-bluish-accent
unpacking source archive /nix/store/5dbr0mlg53aqgjqr669za0g8icihlnhy-Nordic-bluish-accent-standard-buttons
unpacking source archive /nix/store/h00wd4fjl6bvwb0227gj59s33ywcnpzv-Nordic-Polar
unpacking source archive /nix/store/n8q4x8irdh6jca2p6lna7bzb2h1gr9kz-Nordic-Polar-standard-buttons
source root is .
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
renamed '/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/extras/wallpapers/nordic-wall.jpg' -> '/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-n>
renamed '/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/aurorae/Nordic' -> '/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-uns>
renamed '/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/colorschemes/Nordic.colors' -> '/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nord>
renamed '/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/colorschemes/NordicDarker.colors' -> '/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6k>
renamed '/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/colorschemes/nordicbluish.colors' -> '/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6k>
renamed '/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/konsole' -> '/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2>
renamed '/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/kvantum/Nordic' -> '/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-uns>
renamed '/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/kvantum/Nordic-Darker' -> '/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.>
renamed '/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/kvantum/Nordic-Darker-Solid' -> '/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nor>
renamed '/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/kvantum/Nordic-Solid' -> '/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2>
renamed '/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/kvantum/Nordic-bluish' -> '/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.>
renamed '/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/kvantum/Nordic-bluish-solid' -> '/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nor>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel' -> '/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unsta>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic' -> '/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic/contents' -> '/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-no>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic/contents/components' -> '/nix/store/frh35jmcngnhrwyxib0qi4fm>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic/contents/components/artwork' -> '/nix/store/frh35jmcngnhrwyx>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic/contents/components/artwork/README.txt' -> '/nix/store/frh35>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic/contents/components/artwork/logout_primary.svgz' -> '/nix/st>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic/contents/components/artwork/restart_primary.svgz' -> '/nix/s>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic/contents/components/artwork/shutdown_primary.svgz' -> '/nix/>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic/contents/components/ActionButton.qml' -> '/nix/store/frh35jm>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic/contents/components/Battery.qml' -> '/nix/store/frh35jmcngnh>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic/contents/components/Clock.qml' -> '/nix/store/frh35jmcngnhrw>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic/contents/components/KeyboardLayoutButton.qml' -> '/nix/store>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic/contents/components/SessionManagementScreen.qml' -> '/nix/st>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic/contents/components/UserDelegate.qml' -> '/nix/store/frh35jm>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic/contents/components/UserList.qml' -> '/nix/store/frh35jmcngn>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic/contents/components/VirtualKeyboard.qml' -> '/nix/store/frh3>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic/contents/components/WallpaperFader.qml' -> '/nix/store/frh35>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic/contents/lockscreen' -> '/nix/store/frh35jmcngnhrwyxib0qi4fm>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic/contents/lockscreen/config.xml' -> '/nix/store/frh35jmcngnhr>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic/contents/lockscreen/LockOsd.qml' -> '/nix/store/frh35jmcngnh>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic/contents/lockscreen/LockScreen.qml' -> '/nix/store/frh35jmcn>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic/contents/lockscreen/LockScreenUi.qml' -> '/nix/store/frh35jm>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic/contents/lockscreen/MainBlock.qml' -> '/nix/store/frh35jmcng>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic/contents/lockscreen/MediaControls.qml' -> '/nix/store/frh35j>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic/contents/lockscreen/config.qml' -> '/nix/store/frh35jmcngnhr>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic/contents/logout' -> '/nix/store/frh35jmcngnhrwyxib0qi4fmqdfs>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic/contents/logout/Logout.qml' -> '/nix/store/frh35jmcngnhrwyxi>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic/contents/logout/LogoutButton.qml' -> '/nix/store/frh35jmcngn>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic/contents/logout/timer.js' -> '/nix/store/frh35jmcngnhrwyxib0>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic/contents/osd' -> '/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6k>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic/contents/osd/Osd.qml' -> '/nix/store/frh35jmcngnhrwyxib0qi4f>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic/contents/osd/OsdItem.qml' -> '/nix/store/frh35jmcngnhrwyxib0>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic/contents/previews' -> '/nix/store/frh35jmcngnhrwyxib0qi4fmqd>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic/contents/previews/fullscreenpreview.jpg' -> '/nix/store/frh3>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic/contents/previews/preview.png' -> '/nix/store/frh35jmcngnhrw>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic/contents/previews/splash.png' -> '/nix/store/frh35jmcngnhrwy>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic/contents/splash' -> '/nix/store/frh35jmcngnhrwyxib0qi4fmqdfs>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic/contents/splash/images' -> '/nix/store/frh35jmcngnhrwyxib0qi>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic/contents/splash/images/Nordic.png' -> '/nix/store/frh35jmcng>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic/contents/splash/images/busy.svg' -> '/nix/store/frh35jmcngnh>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic/contents/splash/images/logo.png' -> '/nix/store/frh35jmcngnh>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic/contents/splash/Splash.qml' -> '/nix/store/frh35jmcngnhrwyxi>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic/contents/defaults' -> '/nix/store/frh35jmcngnhrwyxib0qi4fmqd>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic/metadata.desktop' -> '/nix/store/frh35jmcngnhrwyxib0qi4fmqdf>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic-bluish' -> '/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nord>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic-bluish/contents' -> '/nix/store/frh35jmcngnhrwyxib0qi4fmqdfs>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic-bluish/contents/components' -> '/nix/store/frh35jmcngnhrwyxi>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic-bluish/contents/components/artwork' -> '/nix/store/frh35jmcn>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic-bluish/contents/components/artwork/README.txt' -> '/nix/stor>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic-bluish/contents/components/artwork/logout_primary.svgz' -> '>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic-bluish/contents/components/artwork/restart_primary.svgz' -> >
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic-bluish/contents/components/artwork/shutdown_primary.svgz' ->>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic-bluish/contents/components/Battery.qml' -> '/nix/store/frh35>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic-bluish/contents/components/Clock.qml' -> '/nix/store/frh35jm>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic-bluish/contents/components/KeyboardLayoutButton.qml' -> '/ni>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic-bluish/contents/components/SessionManagementScreen.qml' -> '>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic-bluish/contents/components/UserList.qml' -> '/nix/store/frh3>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic-bluish/contents/components/VirtualKeyboard.qml' -> '/nix/sto>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic-bluish/contents/components/WallpaperFader.qml' -> '/nix/stor>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic-bluish/contents/components/ActionButton.qml' -> '/nix/store/>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic-bluish/contents/components/UserDelegate.qml' -> '/nix/store/>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic-bluish/contents/logout' -> '/nix/store/frh35jmcngnhrwyxib0qi>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic-bluish/contents/logout/Logout.qml' -> '/nix/store/frh35jmcng>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic-bluish/contents/logout/LogoutButton.qml' -> '/nix/store/frh3>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic-bluish/contents/logout/timer.js' -> '/nix/store/frh35jmcngnh>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic-bluish/contents/osd' -> '/nix/store/frh35jmcngnhrwyxib0qi4fm>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic-bluish/contents/osd/Osd.qml' -> '/nix/store/frh35jmcngnhrwyx>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic-bluish/contents/osd/OsdItem.qml' -> '/nix/store/frh35jmcngnh>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic-bluish/contents/previews' -> '/nix/store/frh35jmcngnhrwyxib0>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic-bluish/contents/previews/fullscreenpreview.jpg' -> '/nix/sto>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic-bluish/contents/previews/preview.png' -> '/nix/store/frh35jm>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic-bluish/contents/previews/splash.png' -> '/nix/store/frh35jmc>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic-bluish/contents/splash' -> '/nix/store/frh35jmcngnhrwyxib0qi>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic-bluish/contents/splash/images' -> '/nix/store/frh35jmcngnhrw>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic-bluish/contents/splash/images/Nordic.png' -> '/nix/store/frh>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic-bluish/contents/splash/images/busy.svg' -> '/nix/store/frh35>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic-bluish/contents/splash/images/logo.png' -> '/nix/store/frh35>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic-bluish/contents/splash/Splash.qml' -> '/nix/store/frh35jmcng>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic-bluish/contents/defaults' -> '/nix/store/frh35jmcngnhrwyxib0>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic-bluish/metadata.desktop' -> '/nix/store/frh35jmcngnhrwyxib0q>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic-darker' -> '/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nord>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic-darker/contents' -> '/nix/store/frh35jmcngnhrwyxib0qi4fmqdfs>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic-darker/contents/components' -> '/nix/store/frh35jmcngnhrwyxi>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic-darker/contents/components/artwork' -> '/nix/store/frh35jmcn>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic-darker/contents/components/artwork/README.txt' -> '/nix/stor>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic-darker/contents/components/artwork/logout_primary.svgz' -> '>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic-darker/contents/components/artwork/restart_primary.svgz' -> >
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic-darker/contents/components/artwork/shutdown_primary.svgz' ->>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic-darker/contents/components/Battery.qml' -> '/nix/store/frh35>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic-darker/contents/components/Clock.qml' -> '/nix/store/frh35jm>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic-darker/contents/components/KeyboardLayoutButton.qml' -> '/ni>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic-darker/contents/components/SessionManagementScreen.qml' -> '>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic-darker/contents/components/UserList.qml' -> '/nix/store/frh3>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic-darker/contents/components/VirtualKeyboard.qml' -> '/nix/sto>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic-darker/contents/components/WallpaperFader.qml' -> '/nix/stor>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic-darker/contents/components/UserDelegate.qml' -> '/nix/store/>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic-darker/contents/components/ActionButton.qml' -> '/nix/store/>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic-darker/contents/lockscreen' -> '/nix/store/frh35jmcngnhrwyxi>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic-darker/contents/lockscreen/config.xml' -> '/nix/store/frh35j>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic-darker/contents/lockscreen/LockOsd.qml' -> '/nix/store/frh35>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic-darker/contents/lockscreen/LockScreen.qml' -> '/nix/store/fr>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic-darker/contents/lockscreen/LockScreenUi.qml' -> '/nix/store/>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic-darker/contents/lockscreen/MediaControls.qml' -> '/nix/store>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic-darker/contents/lockscreen/config.qml' -> '/nix/store/frh35j>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic-darker/contents/lockscreen/MainBlock.qml' -> '/nix/store/frh>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic-darker/contents/logout' -> '/nix/store/frh35jmcngnhrwyxib0qi>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic-darker/contents/logout/Logout.qml' -> '/nix/store/frh35jmcng>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic-darker/contents/logout/LogoutButton.qml' -> '/nix/store/frh3>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic-darker/contents/logout/timer.js' -> '/nix/store/frh35jmcngnh>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic-darker/contents/osd' -> '/nix/store/frh35jmcngnhrwyxib0qi4fm>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic-darker/contents/osd/Osd.qml' -> '/nix/store/frh35jmcngnhrwyx>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic-darker/contents/osd/OsdItem.qml' -> '/nix/store/frh35jmcngnh>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic-darker/contents/previews' -> '/nix/store/frh35jmcngnhrwyxib0>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic-darker/contents/previews/fullscreenpreview.jpg' -> '/nix/sto>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic-darker/contents/previews/preview.png' -> '/nix/store/frh35jm>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic-darker/contents/previews/splash.png' -> '/nix/store/frh35jmc>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic-darker/contents/splash' -> '/nix/store/frh35jmcngnhrwyxib0qi>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic-darker/contents/splash/images' -> '/nix/store/frh35jmcngnhrw>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic-darker/contents/splash/images/busy.svg' -> '/nix/store/frh35>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic-darker/contents/splash/images/logo.png' -> '/nix/store/frh35>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic-darker/contents/splash/images/bg.jpg' -> '/nix/store/frh35jm>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic-darker/contents/splash/Splash.qml' -> '/nix/store/frh35jmcng>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic-darker/contents/defaults' -> '/nix/store/frh35jmcngnhrwyxib0>
'/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel/Nordic-darker/metadata.desktop' -> '/nix/store/frh35jmcngnhrwyxib0q>
renamed '/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/plasma/look-and-feel' -> '/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2>
renamed '/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/folders/Nordic-bluish' -> '/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.>
renamed '/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/folders/Nordic-darker' -> '/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.>
renamed '/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/folders/Nordic-green' -> '/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2>
renamed '/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/cursors/Nordic-cursors' -> '/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2>
renamed '/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/sddm/Nordic' -> '/nix/store/wrx1pnwz538xhafh6yy1fjx8lkga1f67-nordic-2.2.0-unstab>
renamed '/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/sddm/Nordic-bluish' -> '/nix/store/wrx1pnwz538xhafh6yy1fjx8lkga1f67-nordic-2.2.0>
renamed '/nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/themes/Nordic/kde/sddm/Nordic-darker' -> '/nix/store/wrx1pnwz538xhafh6yy1fjx8lkga1f67-nordic-2.2.0>
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
shrinking RPATHs of ELF executables and libraries in /nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25
checking for references to /build/ in /nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25...
patching script interpreter paths in /nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25
shrinking RPATHs of ELF executables and libraries in /nix/store/wrx1pnwz538xhafh6yy1fjx8lkga1f67-nordic-2.2.0-unstable-2024-06-25-sddm
checking for references to /build/ in /nix/store/wrx1pnwz538xhafh6yy1fjx8lkga1f67-nordic-2.2.0-unstable-2024-06-25-sddm...
patching script interpreter paths in /nix/store/wrx1pnwz538xhafh6yy1fjx8lkga1f67-nordic-2.2.0-unstable-2024-06-25-sddm
ERROR: noBrokenSymlinks: the symlink /nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/icons/Nordic-bluish/Places/32/mail-sent.svg points to a missing target>
ERROR: noBrokenSymlinks: the symlink /nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/icons/Nordic-bluish/Places/22/mail-sent.svg points to a missing target>
ERROR: noBrokenSymlinks: the symlink /nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/icons/Nordic-bluish/Places/16/mail-sent.svg points to a missing target>
ERROR: noBrokenSymlinks: the symlink /nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/icons/Nordic-bluish/Places/16/library-podcast.svg points to a missing >
ERROR: noBrokenSymlinks: the symlink /nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/icons/Nordic-green/Places/32/mail-sent.svg points to a missing target >
ERROR: noBrokenSymlinks: the symlink /nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/icons/Nordic-green/Places/22/mail-sent.svg points to a missing target >
ERROR: noBrokenSymlinks: the symlink /nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/icons/Nordic-green/Places/16/mail-sent.svg points to a missing target >
ERROR: noBrokenSymlinks: the symlink /nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/icons/Nordic-green/Places/16/library-podcast.svg points to a missing t>
ERROR: noBrokenSymlinks: the symlink /nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/icons/Nordic-darker/Places/32/mail-sent.svg points to a missing target>
ERROR: noBrokenSymlinks: the symlink /nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/icons/Nordic-darker/Places/22/mail-sent.svg points to a missing target>
ERROR: noBrokenSymlinks: the symlink /nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/icons/Nordic-darker/Places/16/mail-sent.svg points to a missing target>
ERROR: noBrokenSymlinks: the symlink /nix/store/frh35jmcngnhrwyxib0qi4fmqdfsl6kh-nordic-2.2.0-unstable-2024-06-25/share/icons/Nordic-darker/Places/16/library-podcast.svg points to a missing >
ERROR: noBrokenSymlinks: found 12 dangling symlinks and 0 reflexive symlinks
```

### Additional context

Appears to be related to or caused by https://github.com/NixOS/nixpkgs/pull/370750

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.1, NixOS, 25.05 (Warbler), 25.05.20250208.a79cfe0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"home-manager-23.05.tar.gz, nixos, sops-nix"`
 - channels(x): `""`
 - nixpkgs: `/nix/store/j33wzkzndh41cyyy7i18bqm1srlv84cq-source`

### Notify maintainers

@romildo 
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/380553
