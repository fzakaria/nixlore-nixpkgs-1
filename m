From: "l1npengfih" <l1npengfih@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gssg: init at 0-unstable-2024-11-23
Date: Fri, 10 Jan 2025 06:05:35 +0000
Message-ID: <358312.rc1909872341@nixpkgs.nixlore.dev>
In-Reply-To: <358312.patch.bb9fc9fba944@nixpkgs.nixlore.dev>
References: <358312@nixpkgs.nixlore.dev> <358312.patch.bb9fc9fba944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358312#discussion_r1909872341
X-GitHub-Login: l1npengfih
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gs/gssg/package.nix b/pkgs/by-name/gs/gssg/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  lib,
> +  fetchFromSourcehut,
> +  buildGoModule,
> +}:
> +
> +buildGoModule {
> +  pname = "gssg";
> +  version = "0-unstable-2024-11-23";

Please use the date of the git commit for the version. See https://github.com/NixOS/nixpkgs/tree/24a2206ec1be5ecb32acf8ab089333eb75d7c4b1/pkgs#versioning.
