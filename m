From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] firefox, thunderbird: enable wrapped derivations for darwin
Date: Sun, 16 Feb 2025 20:14:22 +0000
Message-ID: <377863.rc1957404899@nixpkgs.nixlore.dev>
In-Reply-To: <377863.patch.b856437376fd@nixpkgs.nixlore.dev>
References: <377863@nixpkgs.nixlore.dev> <377863.patch.b856437376fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377863#discussion_r1957404899
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/midori-unwrapped/package.nix b/pkgs/by-name/mi/midori-unwrapped/package.nix
> @@ -65,5 +66,6 @@ stdenv.mkDerivation rec {
>        raskin
>        ramkromberg
>      ];
> +    broken = true;

We should add a short comment here
