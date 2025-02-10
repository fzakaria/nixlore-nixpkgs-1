From: "mgdbbrt" <mgdbbrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Whitesur-icon-theme
Date: Mon, 10 Feb 2025 10:12:14 +0000
Message-ID: <380279.c2647524224@nixpkgs.nixlore.dev>
In-Reply-To: <380279@nixpkgs.nixlore.dev>
References: <380279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380279#issuecomment-2647524224
X-GitHub-Login: mgdbbrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same problem with fluent-icon-theme:

```
> ERROR: noBrokenSymlinks: the symlink /nix/store/nh2ajy1fhvnjl813zm0i29vv6qxvmp82-Fluent-icon-theme-2024-02-25/share/icons/Fluent/24/places/folder-onedrive.svg points to a missing target /nix/store/nh2ajy1fhvnjl813zm0i29vv6qxvmp82-Fluent-icon-theme-2024-02-25/share/icons/Fluent/24/places/folder-cloud.svg
> ERROR: noBrokenSymlinks: the symlink /nix/store/nh2ajy1fhvnjl813zm0i29vv6qxvmp82-Fluent-icon-theme-2024-02-25/share/icons/Fluent/24/places/certificate-server.svg points to a missing target /nix/store/nh2ajy1fhvnjl813zm0i29vv6qxvmp82-Fluent-icon-theme-2024-02-25/share/icons/Fluent/24/places/folder-locked.svg
> ERROR: noBrokenSymlinks: the symlink /nix/store/nh2ajy1fhvnjl813zm0i29vv6qxvmp82-Fluent-icon-theme-2024-02-25/share/icons/Fluent/24/places/folder-decrypted.svg points to a missing target /nix/store/nh2ajy1fhvnjl813zm0i29vv6qxvmp82-Fluent-icon-theme-2024-02-25/share/icons/Fluent/24/places/folder-unlocked.svg
> ERROR: noBrokenSymlinks: the symlink /nix/store/nh2ajy1fhvnjl813zm0i29vv6qxvmp82-Fluent-icon-theme-2024-02-25/share/icons/Fluent/24/places/server-database.svg points to a missing target /nix/store/nh2ajy1fhvnjl813zm0i29vv6qxvmp82-Fluent-icon-theme-2024-02-25/share/icons/Fluent/24/places/network-server-database.svg
> ERROR: noBrokenSymlinks: the symlink /nix/store/nh2ajy1fhvnjl813zm0i29vv6qxvmp82-Fluent-icon-theme-2024-02-25/share/icons/Fluent/24/places/folder-encrypted.svg points to a missing target /nix/store/nh2ajy1fhvnjl813zm0i29vv6qxvmp82-Fluent-icon-theme-2024-02-25/share/icons/Fluent/24/places/folder-locked.svg
> ERROR: noBrokenSymlinks: the symlink /nix/store/nh2ajy1fhvnjl813zm0i29vv6qxvmp82-Fluent-icon-theme-2024-02-25/share/icons/Fluent/64/applets/preferences-system-tabbox.svg points to a missing target /nix/store/nh2ajy1fhvnjl813zm0i29vv6qxvmp82-Fluent-icon-theme-2024-02-25/share/icons/Fluent/64/applets/preferences-system-windows-effect-flipswitch.svg
> ERROR: noBrokenSymlinks: the symlink /nix/store/nh2ajy1fhvnjl813zm0i29vv6qxvmp82-Fluent-icon-theme-2024-02-25/share/icons/Fluent-dark/24/places/folder-onedrive.svg points to a missing target /nix/store/nh2ajy1fhvnjl813zm0i29vv6qxvmp82-Fluent-icon-theme-2024-02-25/share/icons/Fluent-dark/24/places/folder-cloud.svg
> ERROR: noBrokenSymlinks: the symlink /nix/store/nh2ajy1fhvnjl813zm0i29vv6qxvmp82-Fluent-icon-theme-2024-02-25/share/icons/Fluent-dark/24/places/certificate-server.svg points to a missing target /nix/store/nh2ajy1fhvnjl813zm0i29vv6qxvmp82-Fluent-icon-theme-2024-02-25/share/icons/Fluent-dark/24/places/folder-locked.svg
> ERROR: noBrokenSymlinks: the symlink /nix/store/nh2ajy1fhvnjl813zm0i29vv6qxvmp82-Fluent-icon-theme-2024-02-25/share/icons/Fluent-dark/24/places/folder-decrypted.svg points to a missing target /nix/store/nh2ajy1fhvnjl813zm0i29vv6qxvmp82-Fluent-icon-theme-2024-02-25/share/icons/Fluent-dark/24/places/folder-unlocked.svg
> ERROR: noBrokenSymlinks: the symlink /nix/store/nh2ajy1fhvnjl813zm0i29vv6qxvmp82-Fluent-icon-theme-2024-02-25/share/icons/Fluent-dark/24/places/server-database.svg points to a missing target /nix/store/nh2ajy1fhvnjl813zm0i29vv6qxvmp82-Fluent-icon-theme-2024-02-25/share/icons/Fluent-dark/24/places/network-server-database.svg
> ERROR: noBrokenSymlinks: the symlink /nix/store/nh2ajy1fhvnjl813zm0i29vv6qxvmp82-Fluent-icon-theme-2024-02-25/share/icons/Fluent-dark/24/places/folder-encrypted.svg points to a missing target /nix/store/nh2ajy1fhvnjl813zm0i29vv6qxvmp82-Fluent-icon-theme-2024-02-25/share/icons/Fluent-dark/24/places/folder-locked.svg
> ERROR: noBrokenSymlinks: found 11 dangling symlinks and 0 reflexive symlinks
```
