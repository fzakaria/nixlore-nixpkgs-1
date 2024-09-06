From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] silx: init at 2.1.1, fabio: init at 24.4.0
Date: Fri, 06 Sep 2024 07:58:51 +0000
Message-ID: <340000.rc1746673389@nixpkgs.nixlore.dev>
In-Reply-To: <340000.patch.d887275508bb@nixpkgs.nixlore.dev>
References: <340000@nixpkgs.nixlore.dev> <340000.patch.d887275508bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340000#discussion_r1746673389
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fabio/default.nix b/pkgs/development/python-modules/fabio/default.nix
> @@ -0,0 +1,51 @@
> +{
> +  lib,
> +  buildPythonPackage,
> +  ninja,
> +  fetchPypi,
> +  meson,
> +  python3Packages,

```suggestion
```

You should not use this; the input is already in python3Packages (`python3xxPackages.callPackage`).
