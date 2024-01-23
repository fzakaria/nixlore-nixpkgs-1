From: "robsliwi" <robsliwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plantuml-c4: unstable-2022-08-21 -> 2.8.0
Date: Tue, 23 Jan 2024 12:37:14 +0000
Message-ID: <283150.rc1463222007@nixpkgs.nixlore.dev>
In-Reply-To: <283150.rc1463117405@nixpkgs.nixlore.dev>
References: <283150@nixpkgs.nixlore.dev> <283150.rc1463117405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283150#discussion_r1463222007
X-GitHub-Login: robsliwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/plantuml/plantuml-c4.nix b/pkgs/tools/misc/plantuml/plantuml-c4.nix
> @@ -12,8 +12,8 @@
>  
>  let
>    c4-lib = fetchzip {
> -    url = "https://github.com/plantuml-stdlib/C4-PlantUML/archive/88a3f99150c6ff7953c4a99b184d03412ffdedb1.zip";
> -    sha256 = "sha256-vk4YWdGb47OsI9mApGTQ7OfELRZdBouzKfUZq3kchcM=";
> +    url = "https://github.com/plantuml-stdlib/C4-PlantUML/archive/refs/tags/v2.8.0.zip";
> +    sha256 = "sha256-pGtTFg7HcAFYPrjd+CAaxS4C6Cqaj94aq45v3NpiAxM=";

Thanks for the hint, changed the second occurrence as well: https://github.com/NixOS/nixpkgs/commit/0061010fbc50cff2a9c9c0abe3b7de03093806e8#diff-9de1fe7c42caf79351ddb7ada270e1d0a82c30535f6836e507e1ea1f3c134b94R21
