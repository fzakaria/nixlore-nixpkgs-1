From: "turtton" <turtton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jan: 0.5.17 -> 0.6.5
Date: Sat, 19 Jul 2025 03:41:36 +0000
Message-ID: <424117.rc2217128358@nixpkgs.nixlore.dev>
In-Reply-To: <424117.patch.ef8d81be0469@nixpkgs.nixlore.dev>
References: <424117@nixpkgs.nixlore.dev> <424117.patch.ef8d81be0469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424117#discussion_r2217128358
X-GitHub-Login: turtton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jan/package.nix b/pkgs/by-name/ja/jan/package.nix
> @@ -5,11 +5,11 @@
> [...]
> -  version = "0.5.17";
> +  pname = "Jan";
> +  version = "0.6.4";
>    src = fetchurl {
> -    url = "https://github.com/janhq/jan/releases/download/v${version}/jan-linux-x86_64-${version}.AppImage";
> -    hash = "sha256-Gvjkq4GWC7aYDrlTF7496C5IlcT+vzU+soumrVwux/I=";
> +    url = "https://github.com/janhq/jan/releases/download/v${version}/Jan_${version}_amd64.AppImage";
> +    hash = "sha256-bMsJtu43UGJQ/ZyFsqTofym3BhT/mjvcnAV13WTXDSI=";

```suggestion
    url = "https://github.com/janhq/jan/releases/download/v${version}/Jan_${version}_amd64.AppImage";
    hash = "sha256-0JRaefi8mUGoy63BbPa2C8EE/7/TGSsP1VmmWh7Lsko=";
```
