From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] curl: 8.11.1 -> 8.12.0
Date: Wed, 05 Feb 2025 14:10:09 +0000
Message-ID: <379541.rc1943013742@nixpkgs.nixlore.dev>
In-Reply-To: <379541.patch.bb92d2bed29a@nixpkgs.nixlore.dev>
References: <379541@nixpkgs.nixlore.dev> <379541.patch.bb92d2bed29a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379541#discussion_r1943013742
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/curlMinimal/package.nix b/pkgs/by-name/cu/curlMinimal/package.nix
> @@ -53,23 +53,16 @@ in
> [...]
> +    hash = "sha256-mkYox2S+axqZCVZ8E+jncQQWCd9DshWPysTgXqcJfl0=";
>    };
>  
> -  patches = [
> -    # https://github.com/curl/curl/issues/15725
> -    ./fix-eventfd-free.patch
> -    # https://github.com/curl/curl/issues/15767
> -    ./fix-password-only-netrc.patch

We should also delete the patch files
