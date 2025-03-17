From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] octoprint.plugins.bgcode: init at 0.2.0
Date: Mon, 17 Mar 2025 07:35:06 +0000
Message-ID: <390591.rc1998101902@nixpkgs.nixlore.dev>
In-Reply-To: <390591.patch.8d5c315986ae@nixpkgs.nixlore.dev>
References: <390591@nixpkgs.nixlore.dev> <390591.patch.8d5c315986ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390591#discussion_r1998101902
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libbgcode/package.nix b/pkgs/by-name/li/libbgcode/package.nix
> @@ -7,17 +7,17 @@
> [...]
>    boost,
> -  catch2,
> +  catch2_3,
>  }:
>  stdenv.mkDerivation {
>    pname = "libbgcode";
> -  version = "2023-11-16";
> +  version = "2025-02-19";

Update is also included in https://github.com/NixOS/nixpkgs/pull/390476
