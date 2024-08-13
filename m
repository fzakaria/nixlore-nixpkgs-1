From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] attic-client,attic-server: 0-unstable-2024-02-08 -> 0-unstable-2024-08-01
Date: Tue, 13 Aug 2024 11:21:22 +0000
Message-ID: <334348.rc1715125942@nixpkgs.nixlore.dev>
In-Reply-To: <334348.rc1715097786@nixpkgs.nixlore.dev>
References: <334348@nixpkgs.nixlore.dev> <334348.rc1715097786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334348#discussion_r1715125942
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/attic-client/package.nix b/pkgs/by-name/at/attic-client/package.nix
> @@ -11,13 +11,13 @@
>  }:
>  rustPlatform.buildRustPackage {
>    pname = "attic";
> -  version = "0.1.0";
> +  version = "0-unstable-2024-08-01";

> Why the `0-` prefix?

https://github.com/NixOS/nixpkgs/blob/102b1152a6ea69f4be9d66bde3cb3141d5642b6c/pkgs/README.md#package-naming
