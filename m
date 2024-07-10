From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.dmt-core: init at 2.1.0
Date: Wed, 10 Jul 2024 11:41:38 +0000
Message-ID: <320189.rc1672117840@nixpkgs.nixlore.dev>
In-Reply-To: <320189.patch.132205e87903@nixpkgs.nixlore.dev>
References: <320189@nixpkgs.nixlore.dev> <320189.patch.132205e87903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320189#discussion_r1672117840
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/verilogae/default.nix b/pkgs/development/python-modules/verilogae/default.nix
> @@ -0,0 +1,20 @@
> +{ lib, fetchurl, buildPythonPackage, python3Packages }:

```suggestion
{ lib, fetchurl, buildPythonPackage }:
```
