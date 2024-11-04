From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] matugen: 2.3.0 -> 2.4.0
Date: Mon, 04 Nov 2024 13:15:19 +0000
Message-ID: <353507.rc1827714345@nixpkgs.nixlore.dev>
In-Reply-To: <353507.patch.478934a2a5e3@nixpkgs.nixlore.dev>
References: <353507@nixpkgs.nixlore.dev> <353507.patch.478934a2a5e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353507#discussion_r1827714345
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matugen/package.nix b/pkgs/by-name/ma/matugen/package.nix
> @@ -1,34 +1,35 @@
> [...]
>  
> -  cargoHash = "sha256-pD1NKUJmvMTnYKWjRrGnvbA0zVvGpWRIlf/9ovP9Jq4=";
> +  cargoHash = "sha256-FwQhhwlldDskDzmIOxhwRuUv8NxXCxd3ZmOwqcuWz64=";
>  
>    buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
>      darwin.apple_sdk.frameworks.Security
>      darwin.apple_sdk.frameworks.SystemConfiguration
>    ];

We should also use the new sdk pattern, see https://discourse.nixos.org/t/the-darwin-sdks-have-been-updated/55295/1
