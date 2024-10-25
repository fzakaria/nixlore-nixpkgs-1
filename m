From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.tinygrad: add optional-dependencies
Date: Fri, 25 Oct 2024 06:54:06 +0000
Message-ID: <351006.rc1816103813@nixpkgs.nixlore.dev>
In-Reply-To: <351006.patch.ddc72341a95b@nixpkgs.nixlore.dev>
References: <351006@nixpkgs.nixlore.dev> <351006.patch.ddc72341a95b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351006#discussion_r1816103813
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tinygrad/default.nix b/pkgs/development/python-modules/tinygrad/default.nix
> @@ -45,6 +49,8 @@ buildPythonPackage rec {
>    version = "0.9.2";
>    pyproject = true;
>  
> +  disabled = pythonOlder "3.8";
> +

I would rather not bother with adding the `disabled` field again.
