From: "Janrupf" <Janrupf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NIXOS_OZONE_WL and WaylandLinuxDrmSyncobj
Date: Sat, 26 Apr 2025 02:37:26 +0000
Message-ID: <401931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401931
X-GitHub-Login: Janrupf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Electron 35/Chromium 134 recently added support for `--enable-features=WaylandLinuxDrmSyncobj`. This seems to essentially finally solve every and all flicker problems on NVIDIA GPU's and Wayland.

Maybe it could be considered to add `--enable-features=WaylandLinuxDrmSyncobj` everywhere where `NIXOS_OZONE_WL` is used.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/401931
