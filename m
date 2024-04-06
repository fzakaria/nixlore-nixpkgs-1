From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.apsw: 3.45.1.0 -> 3.45.2.0, python312Packages.appthreat-vulnerability-db: 5.6.6 -> 5.6.7, dep-scan: 5.2.14 -> 5.3.2
Date: Sat, 06 Apr 2024 08:50:07 +0000
Message-ID: <302035.rc1554551245@nixpkgs.nixlore.dev>
In-Reply-To: <302035.patch.4610d2694e53@nixpkgs.nixlore.dev>
References: <302035@nixpkgs.nixlore.dev> <302035.patch.4610d2694e53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302035#discussion_r1554551245
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/apsw/default.nix b/pkgs/development/python-modules/apsw/default.nix
> @@ -10,7 +10,7 @@
>  
>  buildPythonPackage rec {
>    pname = "apsw";
> -  version = "3.45.1.0";
> +  version = "3.45.2.0";

Wouldn't in make sense to merge this commit with the previous one?
