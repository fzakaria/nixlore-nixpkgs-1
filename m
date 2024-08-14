From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poptop: init at 0.1.8
Date: Wed, 14 Aug 2024 14:26:23 +0000
Message-ID: <334606.rc1717038033@nixpkgs.nixlore.dev>
In-Reply-To: <334606.patch.fc95088f1188@nixpkgs.nixlore.dev>
References: <334606@nixpkgs.nixlore.dev> <334606.patch.fc95088f1188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334606#discussion_r1717038033
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/poptop/package.nix b/pkgs/by-name/po/poptop/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +  ...
> +}:
> +let
> +  version = "0.1.8";
> +  pname = "";

`pname` should not be left unset
