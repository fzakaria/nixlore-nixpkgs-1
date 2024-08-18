From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] gepetto-viewer: init at 5.1.0
Date: Sun, 18 Aug 2024 15:43:56 +0000
Message-ID: <324018.rc1721005989@nixpkgs.nixlore.dev>
In-Reply-To: <324018.patch.b883630cfd65@nixpkgs.nixlore.dev>
References: <324018@nixpkgs.nixlore.dev> <324018.patch.b883630cfd65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324018#discussion_r1721005989
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/omniorbpy/default.nix b/pkgs/development/python-modules/omniorbpy/default.nix
> @@ -2,9 +2,8 @@
>    lib,
>    buildPythonPackage,
>    fetchurl,
> -  omniorb,
>    pkg-config,
> -  python3,
> +  python3Packages,

```suggestion
```
