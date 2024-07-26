From: "Daholli" <Daholli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyfa: init at 2.60.1
Date: Fri, 26 Jul 2024 13:38:45 +0000
Message-ID: <314934.rc1693076332@nixpkgs.nixlore.dev>
In-Reply-To: <314934.rc1675612364@nixpkgs.nixlore.dev>
References: <314934@nixpkgs.nixlore.dev> <314934.rc1675612364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314934#discussion_r1693076332
X-GitHub-Login: Daholli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pyfa/package.nix b/pkgs/by-name/py/pyfa/package.nix
> @@ -0,0 +1,33 @@
> +{
> +  lib,
> +  appimageTools,
> +  fetchurl,
> +}:
> +let
> +  pname = "pyfa";
> +  version = "v2.58.3";

should be fixed now, I also updated the version, and learned something new about interactive rebases :D 
sorry for taking so long.
