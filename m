From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild: Document all sources of impurity
Date: Mon, 22 Apr 2024 20:41:57 +0000
Message-ID: <306099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306099
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While this is not an issue when using Flakes to build a NixOS system, the otherwise default way to install has a few sources of impurities.

These should be listed and accounted for in the manual page for `nixos-rebuild`.


See also:

 - #8160
 - #40066

And see:

 - https://github.com/NixOS/nixpkgs/blob/29a7aae02b8f8d93ed98718110c2f0ac61f7fa21/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh#L382-L393

---
GitHub: https://github.com/NixOS/nixpkgs/issues/306099
