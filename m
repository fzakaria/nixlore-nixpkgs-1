From: "a-kenji" <a-kenji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gossip: 0.9 -> 0.11.3
Date: Tue, 13 Aug 2024 13:54:38 +0000
Message-ID: <334369.rc1715337503@nixpkgs.nixlore.dev>
In-Reply-To: <334369.rc1715320157@nixpkgs.nixlore.dev>
References: <334369@nixpkgs.nixlore.dev> <334369.rc1715320157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334369#discussion_r1715337503
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gossip/package.nix b/pkgs/by-name/go/gossip/package.nix
> @@ -18,29 +18,28 @@
> [...]
>  rustPlatform.buildRustPackage rec {
>    pname = "gossip";
> -  version = "0.9";
> +  version = "0.11.3";
>  
>    src = fetchFromGitHub {
> -    hash = "sha256-m0bIpalH12GK7ORcIk+UXwmBORMKXN5AUtdEogtkTRM=";
> +    hash = "sha256-ZDpPoGLcI6ModRq0JEcibHerOrPOA3je1uE5yXsLeeg=";

Ahh, now I understand :). I guess next time I should use the batch feature.
