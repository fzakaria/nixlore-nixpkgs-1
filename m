From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pymanopt: 2.2.0-unstable-2024-07-10 -> 2.2.1
Date: Sat, 14 Dec 2024 00:22:20 +0000
Message-ID: <358232.rc1884673459@nixpkgs.nixlore.dev>
In-Reply-To: <358232.patch.80947c24a8ce@nixpkgs.nixlore.dev>
References: <358232@nixpkgs.nixlore.dev> <358232.patch.80947c24a8ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358232#discussion_r1884673459
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymanopt/default.nix b/pkgs/development/python-modules/pymanopt/default.nix
> @@ -13,16 +13,14 @@
> [...]
> -  env.SETUPTOOLS_SCM_PRETEND_VERSION = "2.2.0";
> -
>    src = fetchFromGitHub {
>      owner = pname;
>      repo = pname;
> -    rev = "1de3b6f47258820fdc072fceaeaa763b9fd263b0";
> -    hash = "sha256-j/fVeMgoLLBgRYFtSj2ZyNJb8iuWlnn2/YpBqUoCAFk=";
> +    rev = version;

```suggestion
    tag = version;
```
