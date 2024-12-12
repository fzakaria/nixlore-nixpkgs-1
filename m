From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.local-attention: init at 1.9.15
Date: Thu, 12 Dec 2024 13:35:01 +0000
Message-ID: <359494.rc1882108461@nixpkgs.nixlore.dev>
In-Reply-To: <359494.patch.f6def22d89df@nixpkgs.nixlore.dev>
References: <359494@nixpkgs.nixlore.dev> <359494.patch.f6def22d89df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359494#discussion_r1882108461
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/local-attention/default.nix b/pkgs/development/python-modules/local-attention/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  lib,
> +  buildPythonPackage,
> +  torch,
> +  einops,
> +  fetchurl,
> +  setuptools,
> +}:
> +buildPythonPackage {

```suggestion
buildPythonPackage rec {
```
