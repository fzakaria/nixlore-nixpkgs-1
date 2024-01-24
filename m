From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prusa-slicer: mark broken for Darwin
Date: Wed, 24 Jan 2024 15:23:17 +0000
Message-ID: <283524.rc1465083849@nixpkgs.nixlore.dev>
In-Reply-To: <283524.patch.3bc1d27aa3f5@nixpkgs.nixlore.dev>
References: <283524@nixpkgs.nixlore.dev> <283524.patch.3bc1d27aa3f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283524#discussion_r1465083849
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/prusa-slicer/default.nix b/pkgs/applications/misc/prusa-slicer/default.nix
> @@ -192,5 +193,6 @@ stdenv.mkDerivation (finalAttrs: {
>      maintainers = with maintainers; [ moredread tweber tmarkus ];
>    } // lib.optionalAttrs (stdenv.isDarwin) {
>      mainProgram = "PrusaSlicer";
> +    broken = true;

When marking broken, where you mark broken, it's important to add a comment with information:
* date of breakage report
* tracking issue URL 
* brief description of error
