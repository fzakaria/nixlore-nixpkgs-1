From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] router: 1.30.1 -> 1.49.1
Date: Sun, 23 Jun 2024 14:02:16 +0000
Message-ID: <308415.rc1650083086@nixpkgs.nixlore.dev>
In-Reply-To: <308415.patch.248925b8c86c@nixpkgs.nixlore.dev>
References: <308415@nixpkgs.nixlore.dev> <308415.patch.248925b8c86c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308415#discussion_r1650083086
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/router/default.nix b/pkgs/servers/http/router/default.nix
> @@ -10,16 +10,16 @@
>  
>  rustPlatform.buildRustPackage rec {
>    pname = "router";
> -  version = "1.30.1";
> +  version = "1.45.1";

Is it possible to bump to 1.49.1?

https://github.com/apollographql/router/releases/tag/v1.49.1
