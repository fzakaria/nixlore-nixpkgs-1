From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update OpenStack packages
Date: Thu, 24 Oct 2024 16:15:19 +0000
Message-ID: <350764.rc1815328577@nixpkgs.nixlore.dev>
In-Reply-To: <350764.patch.290c4406b227@nixpkgs.nixlore.dev>
References: <350764@nixpkgs.nixlore.dev> <350764.patch.290c4406b227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350764#discussion_r1815328577
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-watcherclient/default.nix b/pkgs/development/python-modules/python-watcherclient/default.nix
> @@ -19,7 +19,7 @@
>  
>  buildPythonPackage rec {
>    pname = "python-watcherclient";
> -  version = "4.4.0";
> +  version = "4.5.0";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.8";

meta.homepage should be switched from the barely functionally gitea on opendev.org to https://github.com/openstack/python-watcherclient to allow doing basic things with the repo...
