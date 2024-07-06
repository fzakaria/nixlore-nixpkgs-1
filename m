From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.albumentations: 1.4.9 -> 1.4.11 + fix
Date: Sat, 06 Jul 2024 12:19:25 +0000
Message-ID: <325019.rc1667358837@nixpkgs.nixlore.dev>
In-Reply-To: <325019.patch.3087c3879fd8@nixpkgs.nixlore.dev>
References: <325019@nixpkgs.nixlore.dev> <325019.patch.3087c3879fd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325019#discussion_r1667358837
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/albucore/default.nix b/pkgs/development/python-modules/albucore/default.nix

Could you remove `pythonRelaxDepsHook`?
