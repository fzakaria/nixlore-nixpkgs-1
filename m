From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prisma,prisma-engines: 5.22.0 -> 6.0.1
Date: Fri, 06 Dec 2024 14:53:03 +0000
Message-ID: <359944.rc1873464612@nixpkgs.nixlore.dev>
In-Reply-To: <359944.patch.6cedd792b1d0@nixpkgs.nixlore.dev>
References: <359944@nixpkgs.nixlore.dev> <359944.patch.6cedd792b1d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359944#discussion_r1873464612
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prisma/package.nix b/pkgs/by-name/pr/prisma/package.nix
> @@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    pnpmDeps = pnpm_8.fetchDeps {
>      inherit (finalAttrs) pname version src;
> -    hash = "sha256-2o6ClY0zMctLR4nFmApiYnzXlrN1EqbHkAP/FEcXnEQ=";
> +    hash = "sha256-fOg32w/fQkyn8HBMffUKob7XzOQLtsB642pDdEz/y2E=";
>    };

Could you replace pnpm_8 with pnpm_9 and regenerate hashes?

Edit: Never mind! It was just recently updated to pnpm 9 by you! ^^
