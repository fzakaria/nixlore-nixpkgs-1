From: "Tochiaha" <Tochiaha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cpe: replace gpl3Only to lgpl3Only
Date: Fri, 21 Mar 2025 17:01:44 +0000
Message-ID: <391315.rc2007982415@nixpkgs.nixlore.dev>
In-Reply-To: <391315.rc2004993410@nixpkgs.nixlore.dev>
References: <391315@nixpkgs.nixlore.dev> <391315.rc2004993410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391315#discussion_r2007982415
X-GitHub-Login: Tochiaha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cpe/default.nix b/pkgs/development/python-modules/cpe/default.nix
> @@ -31,7 +31,7 @@ buildPythonPackage rec {
>      changelog = "https://github.com/nilp0inter/cpe/releases/tag/v${version}";
>      description = "Common platform enumeration for python";
>      homepage = "https://github.com/nilp0inter/cpe";
> -    license = lib.licenses.gpl3Only;
> +    license = lib.licenses.lgpl3Only;

 #391901 @drupol
