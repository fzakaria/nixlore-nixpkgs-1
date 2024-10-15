From: "Daholli" <Daholli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyfa: init at 2.60.1
Date: Tue, 15 Oct 2024 21:18:36 +0000
Message-ID: <314934.rc1802031931@nixpkgs.nixlore.dev>
In-Reply-To: <314934.rc1801843658@nixpkgs.nixlore.dev>
References: <314934@nixpkgs.nixlore.dev> <314934.rc1801843658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314934#discussion_r1802031931
X-GitHub-Login: Daholli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pyfa/package.nix b/pkgs/by-name/py/pyfa/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  lib,
> +  appimageTools,
> +  fetchurl,
> +}:
> +let
> +  version = "2.60.1";
> +in
> +appimageTools.wrapType1 {

i guess that is the better documentation :D
