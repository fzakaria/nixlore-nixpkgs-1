From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python312Packages.{jax,jaxlib}: 0.4.28 -> 0.4.38; use jaxlib-bin by default
Date: Sun, 08 Dec 2024 14:14:41 +0000
Message-ID: <363130.rc1874839071@nixpkgs.nixlore.dev>
In-Reply-To: <363130.patch.214660c708de@nixpkgs.nixlore.dev>
References: <363130@nixpkgs.nixlore.dev> <363130.patch.214660c708de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363130#discussion_r1874839071
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxlib/bin.nix b/pkgs/development/python-modules/jaxlib/bin.nix
> @@ -231,15 +238,18 @@ buildPythonPackage {
>      license = licenses.asl20;
>      maintainers = with maintainers; [ samuela ];
>      platforms = [
> +      "aarch64-linux"
>        "aarch64-darwin"
>        "x86_64-linux"
>        "x86_64-darwin"
>      ];

```suggestion
```
Shouldn't we remove the `platforms` attribute entirely as they are now all supported (which is the default) ?
