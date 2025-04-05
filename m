From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.shippinglabel: fix build
Date: Sat, 05 Apr 2025 11:15:26 +0000
Message-ID: <396272.rc2029843751@nixpkgs.nixlore.dev>
In-Reply-To: <396272.patch.245ad604c43c@nixpkgs.nixlore.dev>
References: <396272@nixpkgs.nixlore.dev> <396272.patch.245ad604c43c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396272#discussion_r2029843751
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/shippinglabel/default.nix b/pkgs/development/python-modules/shippinglabel/default.nix
> @@ -27,13 +29,10 @@ buildPythonPackage rec {
>      domdf-python-tools
>      packaging
>      typing-extensions
> +    hatchling

This is wrong and belongs into build-system https://github.com/domdfcoding/shippinglabel/blob/master/pyproject.toml#L2
