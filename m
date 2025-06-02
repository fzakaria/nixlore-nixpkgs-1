From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ranger: use unstable version instead of 1.9.4 (broken build)
Date: Mon, 02 Jun 2025 12:26:44 +0000
Message-ID: <410796.rc2120994371@nixpkgs.nixlore.dev>
In-Reply-To: <410796.rc2120909464@nixpkgs.nixlore.dev>
References: <410796@nixpkgs.nixlore.dev> <410796.rc2120909464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410796#discussion_r2120994371
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/ranger/package.nix b/pkgs/by-name/ra/ranger/package.nix
> @@ -12,18 +12,17 @@
> [...]
>  }:
>  
> -python3Packages.buildPythonApplication rec {
> +python3Packages.buildPythonApplication {
>    pname = "ranger";
> -  version = "1.9.4";
> -
> +  version = "1.9.3-unstable-2025-05-23";

Upstream's master branch is still on top of 1.9.3. 1.9.4 only exists on top of the `stable` branch. So while confusing, this is correct.
