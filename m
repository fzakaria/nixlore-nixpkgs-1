From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libndctl: 71.1 -> 79
Date: Thu, 22 Aug 2024 11:47:13 +0000
Message-ID: <322392.rc1726904226@nixpkgs.nixlore.dev>
In-Reply-To: <322392.rc1720009882@nixpkgs.nixlore.dev>
References: <322392@nixpkgs.nixlore.dev> <322392.rc1720009882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322392#discussion_r1726904226
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libndctl/default.nix b/pkgs/development/libraries/libndctl/default.nix
> @@ -1,43 +1,65 @@
> [...]
>  
>    patchPhase = ''
>      patchShebangs test
>  
>      substituteInPlace git-version --replace /bin/bash ${stdenv.shell}
>      substituteInPlace git-version-gen --replace /bin/sh ${stdenv.shell}
> -
> -    echo "m4_define([GIT_VERSION], [${version}])" > version.m4;

If the version ends up in the application correctly, it doesn't matter how we got it in. Can we set the new option?
