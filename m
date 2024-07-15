From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Create ansible gendoc
Date: Mon, 15 Jul 2024 14:51:24 +0000
Message-ID: <327352.rc1677961765@nixpkgs.nixlore.dev>
In-Reply-To: <327352.patch.05ef34299c37@nixpkgs.nixlore.dev>
References: <327352@nixpkgs.nixlore.dev> <327352.patch.05ef34299c37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327352#discussion_r1677961765
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/giturlparse/default.nix b/pkgs/development/python-modules/giturlparse/default.nix
> @@ -0,0 +1,19 @@
> +{ buildPythonPackage
> +, fetchPypi
> +, lib
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "giturlparse";
> +  version = "0.12.0";

```suggestion
  version = "0.12.0";

```
