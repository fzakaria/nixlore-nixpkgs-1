From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] jupyter updates 2025-01-18
Date: Sat, 18 Jan 2025 11:02:18 +0000
Message-ID: <374760.rc1921044695@nixpkgs.nixlore.dev>
In-Reply-To: <374760.patch.23b95cf5dfbc@nixpkgs.nixlore.dev>
References: <374760@nixpkgs.nixlore.dev> <374760.patch.23b95cf5dfbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374760#discussion_r1921044695
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jupyter-events/default.nix b/pkgs/development/python-modules/jupyter-events/default.nix
> @@ -26,25 +29,36 @@
> [...]
>  buildPythonPackage rec {
>    pname = "jupyter-events";
> -  version = "0.10.0";
> +  version = "0.11.0";
>    pyproject = true;
>  
> -  disabled = pythonOlder "3.8";
> +  disabled = pythonOlder "3.9";

Don't you want to simply get rid of this ?
