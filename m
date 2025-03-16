From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] turbo: 2.4.2 -> 2.4.5-canary.4
Date: Sun, 16 Mar 2025 09:06:59 +0000
Message-ID: <389948.rc1997536668@nixpkgs.nixlore.dev>
In-Reply-To: <389948.patch.39e1e1c40b78@nixpkgs.nixlore.dev>
References: <389948@nixpkgs.nixlore.dev> <389948.patch.39e1e1c40b78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389948#discussion_r1997536668
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/turbo-unwrapped/package.nix b/pkgs/by-name/tu/turbo-unwrapped/package.nix
> @@ -15,19 +15,19 @@
> [...]
> +rustPlatform.buildRustPackage (finalAttrs: {
>    pname = "turbo-unwrapped";
> -  version = "2.4.2";
> +  version = "2.4.5-canary.4";
>  
>    src = fetchFromGitHub {
>      owner = "vercel";
>      repo = "turbo";

the repo has been renamed to `turborepo`. Github is smart enough to do a redirect, but it might make sense to point directly to the right repo here.
