From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] libtatsu: init, libimobiledevice-drvs: update all with minor rebuilds
Date: Fri, 18 Oct 2024 17:42:04 +0000
Message-ID: <349567.rc1806828315@nixpkgs.nixlore.dev>
In-Reply-To: <349567.patch.1e713bc30e3d@nixpkgs.nixlore.dev>
References: <349567@nixpkgs.nixlore.dev> <349567.patch.1e713bc30e3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349567#discussion_r1806828315
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/id/ideviceinstaller/package.nix b/pkgs/by-name/id/ideviceinstaller/package.nix
> @@ -1,42 +1,47 @@
> [...]
>      libimobiledevice
>      libzip
> +    usbmuxd
>    ];
>  
>    # the package uses zip_get_num_entries, which is deprecated
> -  env.NIX_CFLAGS_COMPILE = toString [
> +  NIX_CFLAGS_COMPILE = toString [

```suggestion
  env.NIX_CFLAGS_COMPILE = toString [
```
