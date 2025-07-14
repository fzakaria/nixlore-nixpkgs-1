From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] n8n: 1.100.1 -> 1.101.2
Date: Mon, 14 Jul 2025 16:18:55 +0000
Message-ID: <424639.rc2205318206@nixpkgs.nixlore.dev>
In-Reply-To: <424639.rc2204695952@nixpkgs.nixlore.dev>
References: <424639@nixpkgs.nixlore.dev> <424639.rc2204695952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424639#discussion_r2205318206
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/n8/n8n/package.nix b/pkgs/by-name/n8/n8n/package.nix
> @@ -17,18 +17,18 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "n8n";
> -  version = "1.100.1";
> +  version = "1.101.2";

>  So all's left is for me to understand what must be done to get these 4 test checks to be executed.

Don't worry about them, generally you can ignore these 4 darwin checks

Looks like there are not enough physical darwin machines to run every PR's checks in a reasonable time (https://github.com/NixOS/nixpkgs/issues/413633). It won't stop your PR from getting merged and the checks themselves are not that important. Usually if a package has darwin/linux-specific code, or it's known to behave differently on linux and darwin, then it's valuable if someone with darwin machine can test the changes. For `n8n` I think it should work just as fine on darwin as on linux, but extra testing is always welcome in case you have a Mac
