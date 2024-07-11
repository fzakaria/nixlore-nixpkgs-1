From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] everest-mons: init at 2.0.0
Date: Thu, 11 Jul 2024 23:56:56 +0000
Message-ID: <294416.rc1674832495@nixpkgs.nixlore.dev>
In-Reply-To: <294416.r2173332135@nixpkgs.nixlore.dev>
References: <294416@nixpkgs.nixlore.dev> <294416.r2173332135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294416#discussion_r1674832495
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/celeste/mons/default.nix b/pkgs/tools/games/celeste/mons/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +, pyyaml
> +, urllib3
> +, platformdirs
> +, update-python-libraries
> +, setuptools-scm
> +} :
> +
> +buildPythonPackage rec {

```suggestion
python3Packages.buildPythonApplication rec {
```
Since this is an application, please use `buildPythonApplication` instead.
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#building-packages-and-applications-building-packages-and-applications
