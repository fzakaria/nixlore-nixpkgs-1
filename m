From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] update jetbrains toolbox to latest version
Date: Thu, 04 Jul 2024 17:41:54 +0000
Message-ID: <324337.rc1665959604@nixpkgs.nixlore.dev>
In-Reply-To: <324337@nixpkgs.nixlore.dev>
References: <324337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324337#discussion_r1665959604
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/je/jetbrains-toolbox/package.nix b/pkgs/by-name/je/jetbrains-toolbox/package.nix
> @@ -9,11 +9,11 @@
> [...]
>    pname = "jetbrains-toolbox";
> -  version = "2.3.2.31487";
> +  version = "2.4.0.32175";
>  
>    src = fetchzip {
>      url = "https://download.jetbrains.com/toolbox/jetbrains-toolbox-${version}.tar.gz";
> -    sha256 = "sha256-5dgtaqi9cMpEoSl3MRaHWzCA8ktU5Mgjvt9CnBzr1ME=";
> +    sha256 = "sha256-+EKl8o+S5nwV3u+RrhxuOm/6dLH6zRSvFnyaZRO8xc0=";

```suggestion
    hash = "sha256-+EKl8o+S5nwV3u+RrhxuOm/6dLH6zRSvFnyaZRO8xc0=";
```
