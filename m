From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] treewide: remove usage of pname from all ruby projects, fix typo in coltrane, migrate html-proofer to by-name
Date: Mon, 16 Jun 2025 10:23:01 +0000
Message-ID: <413258.rc2149599617@nixpkgs.nixlore.dev>
In-Reply-To: <413258.patch.a0083b4cb8c7@nixpkgs.nixlore.dev>
References: <413258@nixpkgs.nixlore.dev> <413258.patch.a0083b4cb8c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413258#discussion_r2149599617
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ht/html-proofer/package.nix b/pkgs/by-name/ht/html-proofer/package.nix
> @@ -5,15 +5,14 @@
>    bundlerUpdateScript,
>  }:
>  
> -bundlerEnv rec {
> -  name = "${pname}-${version}";
> +bundlerEnv {
>    pname = "html-proofer";
> -  version = (import ./gemset.nix).html-proofer.version;

Why is this removed?
