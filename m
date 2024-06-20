From: "mjoerg" <mjoerg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.spsdk 2.1.1 -> 2.2.0
Date: Thu, 20 Jun 2024 08:44:11 +0000
Message-ID: <321158.rc1647209977@nixpkgs.nixlore.dev>
In-Reply-To: <321158.patch.719a79df78c1@nixpkgs.nixlore.dev>
References: <321158@nixpkgs.nixlore.dev> <321158.patch.719a79df78c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321158#discussion_r1647209977
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spsdk/default.nix b/pkgs/development/python-modules/spsdk/default.nix
> @@ -40,19 +39,20 @@
> [...]
>      owner = "nxp-mcuxpresso";
>      repo = "spsdk";
>      rev = "refs/tags/${version}";
> -    hash = "sha256-cWz2zML/gb9l2C5VEBti+nX3ZLyGbLFyLZGjk5GfTJw=";
> +    hash = "sha256-2CFxJAP87ysly0i4AfODbwUt5W287+OK7fatdPco7e4=";
>    };
>  
>    nativeBuildInputs = [

```suggestion
  build-system = [
```
