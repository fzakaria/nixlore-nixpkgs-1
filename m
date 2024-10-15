From: "Daholli" <Daholli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyfa: init at 2.60.1
Date: Tue, 15 Oct 2024 21:01:48 +0000
Message-ID: <314934.rc1802006801@nixpkgs.nixlore.dev>
In-Reply-To: <314934.rc1801843658@nixpkgs.nixlore.dev>
References: <314934@nixpkgs.nixlore.dev> <314934.rc1801843658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314934#discussion_r1802006801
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

At least according to the tool it says you have to choose the appropriate one, and I started with Type2 and at the time this didn't work. But maybe there has been changes to the tool since end of may

https://ryantm.github.io/nixpkgs/builders/images/appimagetools/
