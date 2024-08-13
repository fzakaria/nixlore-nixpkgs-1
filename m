From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] attic-client,attic-server: 0-unstable-2024-02-08 -> 0-unstable-2024-08-01
Date: Tue, 13 Aug 2024 11:44:03 +0000
Message-ID: <334348.rc1715151846@nixpkgs.nixlore.dev>
In-Reply-To: <334348.rc1715097786@nixpkgs.nixlore.dev>
References: <334348@nixpkgs.nixlore.dev> <334348.rc1715097786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334348#discussion_r1715151846
X-GitHub-Login: aciceri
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

Oh I didn't know, thanks :)
