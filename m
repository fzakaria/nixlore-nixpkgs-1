From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pipenv: 2024.2.0 -> 2024.4.0
Date: Fri, 21 Feb 2025 10:48:43 +0000
Message-ID: <383880.rc1965275186@nixpkgs.nixlore.dev>
In-Reply-To: <383880.patch.91155d416d73@nixpkgs.nixlore.dev>
References: <383880@nixpkgs.nixlore.dev> <383880.patch.91155d416d73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383880#discussion_r1965275186
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pipenv/package.nix b/pkgs/by-name/pi/pipenv/package.nix
> @@ -31,14 +31,14 @@ let
>  in
>  buildPythonApplication rec {
>    pname = "pipenv";
> -  version = "2024.2.0";
> +  version = "2024.4.0";
>    format = "pyproject";

```suggestion
  pyproject = true;
```
