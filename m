From: "itslychee" <itslychee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] celeste64: add package
Date: Wed, 31 Jan 2024 08:40:19 +0000
Message-ID: <285232.rc1472476528@nixpkgs.nixlore.dev>
In-Reply-To: <285232.rc1472464399@nixpkgs.nixlore.dev>
References: <285232@nixpkgs.nixlore.dev> <285232.rc1472464399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285232#discussion_r1472476528
X-GitHub-Login: itslychee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/celeste64/package.nix b/pkgs/by-name/ce/celeste64/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +  ...
> +}: let
> +  rev = "62417823a30582e8561075fe0f7d4b398aedc353";
> +  version = builtins.substring 0 6 rev;
> +in
> +  buildDotnetModule {
> +    pname = "celeste64";
> +    version = "2024.01.31-${version}";

I think yours is the right one
