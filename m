From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ansible-navigator: migrate from python3Packages; modernize
Date: Thu, 08 Aug 2024 01:47:44 +0000
Message-ID: <333097.rc1708391808@nixpkgs.nixlore.dev>
In-Reply-To: <333097.rc1708216149@nixpkgs.nixlore.dev>
References: <333097@nixpkgs.nixlore.dev> <333097.rc1708216149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333097#discussion_r1708391808
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/ansible-navigator/package.nix b/pkgs/by-name/an/ansible-navigator/package.nix
> @@ -1,23 +1,21 @@
> [...]
> -
> -buildPythonPackage rec {
> +python3Packages.buildPythonApplication rec {
>    pname = "ansible-navigator";
>    version = "24.7.0";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.10";

Missed that, thanks!
