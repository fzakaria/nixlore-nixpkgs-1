From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xfce.thunar: not obvious how to overrideAttrs
Date: Fri, 11 Jul 2025 17:47:12 +0000
Message-ID: <424367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424367
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's currently unclear how to override the attributes of the unwrapped thunar derivation, e.g. to apply patches, when also using `thunarPlugins`, because in that case the unwrapped derivation doesn't seem to be exposed to the user at all:

https://github.com/NixOS/nixpkgs/blob/9807714d6944a957c2e036f84b0ff8caf9930bc0/pkgs/desktops/xfce/core/thunar/default.nix#L89-L97

@NixOS/xfce

---
GitHub: https://github.com/NixOS/nixpkgs/issues/424367
