From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustic: simplify shell completion installation
Date: Fri, 06 Jun 2025 05:18:45 +0000
Message-ID: <414282.rc2131523978@nixpkgs.nixlore.dev>
In-Reply-To: <414282.patch.8e2aa7dae048@nixpkgs.nixlore.dev>
References: <414282@nixpkgs.nixlore.dev> <414282.patch.8e2aa7dae048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414282#discussion_r2131523978
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rustic/package.nix b/pkgs/by-name/ru/rustic/package.nix
> @@ -17,25 +17,23 @@ rustPlatform.buildRustPackage rec {
>      hash = "sha256-HYPzgynCeWDRRNyACHqnzkjn6uZWS0TDHuJE9STJxbQ=";
>    };
>  
> -  useFetchCargoVendor = true;

Why do you remove this? I can not build anymore with this line removed (and the `cargoHash` being invalidated)
