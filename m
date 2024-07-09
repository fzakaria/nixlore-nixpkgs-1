From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beanprice: init at 20240619
Date: Tue, 09 Jul 2024 21:32:18 +0000
Message-ID: <325901.rc1671264967@nixpkgs.nixlore.dev>
In-Reply-To: <325901@nixpkgs.nixlore.dev>
References: <325901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325901#discussion_r1671264967
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beanprice/default.nix b/pkgs/development/python-modules/beanprice/default.nix
> @@ -0,0 +1,39 @@
> +{ lib
> +, python3
> +, fetchFromGitHub
> +, buildPythonPackage
> +}:
> +buildPythonPackage rec {
> +  pname = "beanprice";
> +  version = "20240619";

```suggestion
  version = "0-unstable-2024-06-19";
```
