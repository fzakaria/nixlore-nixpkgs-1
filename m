From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] ibus-engines.mozc-ut: init at 2.30.5544.102
Date: Thu, 19 Sep 2024 13:58:24 +0000
Message-ID: <314248.rc1766892375@nixpkgs.nixlore.dev>
In-Reply-To: <314248.rc1754973305@nixpkgs.nixlore.dev>
References: <314248@nixpkgs.nixlore.dev> <314248.rc1754973305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314248#discussion_r1766892375
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-mozc/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-mozc/default.nix

@musjj I'll try moving this package to `pkgs/by-name/mo/mozc/package.nix`.
Let me know if this causes any issues with the fcitx5 implementation.
