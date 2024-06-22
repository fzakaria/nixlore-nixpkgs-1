From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Re-add grab-site with updates to dependencies for python 3.12
Date: Sat, 22 Jun 2024 08:16:46 +0000
Message-ID: <321601.rc1649599934@nixpkgs.nixlore.dev>
In-Reply-To: <321601.patch.8f76f1a6b20f@nixpkgs.nixlore.dev>
References: <321601@nixpkgs.nixlore.dev> <321601.patch.8f76f1a6b20f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321601#discussion_r1649599934
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yapsy/default.nix b/pkgs/development/python-modules/yapsy/default.nix
> @@ -4,9 +4,10 @@
>    fetchFromGitHub,
>    setuptools,
>    pytestCheckHook,
> +  python,
>  }:
>  
> -buildPythonPackage {
> +with python.pkgs; buildPythonPackage {

can you explain the reason for this change ?
