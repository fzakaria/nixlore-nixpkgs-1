From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] ibus-engines.mozc-ut: init at 2.30.5544.102
Date: Wed, 11 Sep 2024 15:31:58 +0000
Message-ID: <314248.rc1754973305@nixpkgs.nixlore.dev>
In-Reply-To: <314248.patch.5566c5f66615@nixpkgs.nixlore.dev>
References: <314248@nixpkgs.nixlore.dev> <314248.patch.5566c5f66615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314248#discussion_r1754973305
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-mozc/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-mozc/default.nix

Could this be turned into a new separate package instead (e.g. `mozc/default.nix`)? It looks like that this package could also be reused for `fcitx5-mozc`, so I don't think it should be an ibus-specific package.
