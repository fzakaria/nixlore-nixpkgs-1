From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mdbook: 0.4.37 -> 0.4.40
Date: Fri, 05 Jul 2024 12:03:44 +0000
Message-ID: <324432.rc1666725863@nixpkgs.nixlore.dev>
In-Reply-To: <324432.rc1665592483@nixpkgs.nixlore.dev>
References: <324432@nixpkgs.nixlore.dev> <324432.rc1665592483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324432#discussion_r1666725863
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9744,7 +9744,7 @@ with pkgs;
>  
>    md2gemini = with python3.pkgs; toPythonApplication md2gemini;
>  
> -  mdbook = callPackage ../tools/text/mdbook {
> +  mdbook = callPackage ../by-name/md/mdbook/package.nix {
>      inherit (darwin.apple_sdk.frameworks) CoreServices;
>    };

I am not sure how to fix this.
