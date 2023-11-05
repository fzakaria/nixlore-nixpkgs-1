From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Enable networkd by default
Date: Sun, 05 Nov 2023 16:01:20 +0000
Message-ID: <264967.rc1382601426@nixpkgs.nixlore.dev>
In-Reply-To: <264967.patch.34e8f58cb3da@nixpkgs.nixlore.dev>
References: <264967@nixpkgs.nixlore.dev> <264967.patch.34e8f58cb3da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264967#discussion_r1382601426
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/knot.nix b/nixos/tests/knot.nix
> @@ -57,6 +57,7 @@ in {
>            { address = "fd00::1"; prefixLength = 64; }
>          ];
>        };
> +

If we only touch whitespace we might as well drop those to keep the PR smaller.
