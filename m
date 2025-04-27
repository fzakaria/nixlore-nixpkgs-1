From: "Tyler-Hardin" <Tyler-Hardin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goose-cli: 1.0.17 -> 1.0.23
Date: Sun, 27 Apr 2025 10:33:20 +0000
Message-ID: <402247.rc2062588395@nixpkgs.nixlore.dev>
In-Reply-To: <402247.patch.89d1c8d1430e@nixpkgs.nixlore.dev>
References: <402247@nixpkgs.nixlore.dev> <402247.patch.89d1c8d1430e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402247#discussion_r2062588395
X-GitHub-Login: Tyler-Hardin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goose-cli/package.nix b/pkgs/by-name/go/goose-cli/package.nix
> @@ -54,20 +62,17 @@ rustPlatform.buildRustPackage rec {
>  
>    __darwinAllowLocalNetworking = true;
>  
> -  checkFlags =

nix fmt wanted the indent change....
