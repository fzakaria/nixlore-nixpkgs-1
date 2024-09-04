From: "stv0g" <stv0g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] ethercat: Kernel module, documentation, NixOS module and VM test
Date: Wed, 04 Sep 2024 06:36:27 +0000
Message-ID: <302959.rc1743150972@nixpkgs.nixlore.dev>
In-Reply-To: <302959.rc1742617548@nixpkgs.nixlore.dev>
References: <302959@nixpkgs.nixlore.dev> <302959.rc1742617548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302959#discussion_r1743150972
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/et/ethercat/package.nix b/pkgs/by-name/et/ethercat/package.nix
> @@ -15,7 +22,9 @@ stdenv.mkDerivation (finalAttrs: {
>      owner = "etherlab.org";
>      repo = "ethercat";
>      rev = "refs/tags/${finalAttrs.version}";
> -    hash = "sha256-fvuyADZzH1lHo1TkGd9s3n2n8y9vsGgs/ZOakIw48WI=";
> +    hash = "sha256-w1aoznLjCHh+dN2fyfpKpzq68B4D/rert2XFpTxk/F4=";
> +    fetchSubmodules = true;
> +    leaveDotGit = true;

The Git information is used in the documentation here:

https://github.com/NixOS/nixpkgs/blob/14a1b28727fac1532a2b21269c0f5f0d317e4405/pkgs/by-name/et/ethercat/package.nix#L61

I am not sure how I could mock the Git commit date or hash..
