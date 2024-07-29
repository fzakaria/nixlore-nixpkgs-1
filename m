From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-option: rewrite as a nix script
Date: Mon, 29 Jul 2024 14:17:16 +0000
Message-ID: <313497.rc1695322201@nixpkgs.nixlore.dev>
In-Reply-To: <313497.rc1643322290@nixpkgs.nixlore.dev>
References: <313497@nixpkgs.nixlore.dev> <313497.rc1643322290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313497#discussion_r1695322201
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixos-option/default.nix b/pkgs/tools/nix/nixos-option/default.nix
> @@ -1,38 +1,38 @@
> [...]
> +, substitute
>  , installShellFiles
>  , nix
> +, jq
>  }:
>  
> -stdenv.mkDerivation {
> +substitute {

We cannot install that manpage currently with `writeShellApplication`.
