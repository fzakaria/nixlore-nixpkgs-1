From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Wayland] Fcitx5 module should NOT set *_IM_MODULE env variables (likely same thing for IBus)
Date: Mon, 27 Nov 2023 15:01:29 +0000
Message-ID: <270432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270432
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Upon login, Fcitx5 presents a popup notification telling me to unset `QT_IM_MODULE` and `GTK_IM_MODULE`. This is specifically in the Plasma 6 (alpha) Wayland session. The environment variables appear to be set in the Fcitx5 NixOS module.

### Notify maintainers

@NickCao @linsui

also @jian-lin for ibus. I'm not sure if the other IMEs are supposed to work on Wayland at all.

### Metadata

(nixos-unstable with Plasma 6 alpha from nix-community/kde2nix)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/270432
