From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "python3Packages.pytensor: 2.26.4 -> 2.28.0"
Date: Mon, 24 Feb 2025 09:24:06 +0000
Message-ID: <384640.rc1967267223@nixpkgs.nixlore.dev>
In-Reply-To: <384640.rc1967240732@nixpkgs.nixlore.dev>
References: <384640@nixpkgs.nixlore.dev> <384640.rc1967240732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384640#discussion_r1967267223
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytensor/default.nix b/pkgs/development/python-modules/pytensor/default.nix
> @@ -32,14 +32,14 @@
>  
>  buildPythonPackage rec {
>    pname = "pytensor";
> -  version = "2.28.0";
> +  version = "2.26.4";

> Doesn't this effectively reverts the update itself?

Right. Created a new PR to address the issue https://github.com/NixOS/nixpkgs/pull/384716
