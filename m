From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rockcraft: init at 1.2.2
Date: Mon, 25 Mar 2024 19:31:20 +0000
Message-ID: <295646.rc1538131644@nixpkgs.nixlore.dev>
In-Reply-To: <295646.r1958605159@nixpkgs.nixlore.dev>
References: <295646@nixpkgs.nixlore.dev> <295646.r1958605159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295646#discussion_r1538131644
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydantic-yaml_0/default.nix b/pkgs/development/python-modules/pydantic-yaml_0/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +, buildPythonPackage
> +, fetchFromGitHub
> +, nix-update-script
> +, python3
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pydantic_yaml_0";

We normalize pname and the attr and all underscores should become minus.
