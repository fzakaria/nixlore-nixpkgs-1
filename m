From: "funkeleinhorn" <funkeleinhorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flashprog: 1.2 -> 1.3
Date: Wed, 13 Nov 2024 09:15:12 +0000
Message-ID: <355415.rc1839804575@nixpkgs.nixlore.dev>
In-Reply-To: <355415.patch.a83c3c5546c1@nixpkgs.nixlore.dev>
References: <355415@nixpkgs.nixlore.dev> <355415.patch.a83c3c5546c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355415#discussion_r1839804575
X-GitHub-Login: funkeleinhorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flashprog/package.nix b/pkgs/by-name/fl/flashprog/package.nix
> @@ -14,12 +14,12 @@
> [...]
> -  version = "1.2";
> +  version = "1.3";
>  
>    src = fetchgit {
>      url = "https://review.sourcearcade.org/flashprog";
> -    rev = "v${finalAttrs.version}";
> -    hash = "sha256-Z09hZ4a/G3DhWCmSkPyKs7ecSFBUfez7IWWxIhH3LyI=";
> +    rev = "9fc7d7bffa587b1ef82d313e4a098f5afe0a17da";

What was your reasoning to change this back to identify releases by commit hash instead of tags? Looks good otherwise.
