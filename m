From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.pypdf: 4.2.0 -> 4.3.1
Date: Tue, 23 Jul 2024 18:31:03 +0000
Message-ID: <328940.rc1688521014@nixpkgs.nixlore.dev>
In-Reply-To: <328940.patch.ab5a40ef7fc6@nixpkgs.nixlore.dev>
References: <328940@nixpkgs.nixlore.dev> <328940.patch.ab5a40ef7fc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328940#discussion_r1688521014
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pypdf/default.nix b/pkgs/development/python-modules/pypdf/default.nix
> @@ -27,7 +27,7 @@
>  
>  buildPythonPackage rec {
>    pname = "pypdf";
> -  version = "4.2.0";
> +  version = "4.3.1";
>    format = "pyproject";

Also we can just set pyproject = true here
