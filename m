From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbqa: move to python3Packages.nbqa
Date: Sat, 21 Sep 2024 02:40:48 +0000
Message-ID: <343376.rc1769456919@nixpkgs.nixlore.dev>
In-Reply-To: <343376.patch.608acb2cdb0f@nixpkgs.nixlore.dev>
References: <343376@nixpkgs.nixlore.dev> <343376.patch.608acb2cdb0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343376#discussion_r1769456919
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nbqa/default.nix b/pkgs/development/python-modules/nbqa/default.nix
> @@ -1,18 +1,33 @@
>  {
>    lib,
> -  python3,
> +  buildPythonPackage,

Could you split this into three commits?

1. `nixfmt`
2. Manual refactoring
3. Moving the package
