From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yandex-music: 5.18.2 -> 5.23.2
Date: Tue, 22 Oct 2024 07:00:36 +0000
Message-ID: <350288.rc1810063453@nixpkgs.nixlore.dev>
In-Reply-To: <350288.patch.498a93a6307a@nixpkgs.nixlore.dev>
References: <350288@nixpkgs.nixlore.dev> <350288.patch.498a93a6307a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350288#discussion_r1810063453
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yandex-music/package.nix b/pkgs/by-name/ya/yandex-music/package.nix
> @@ -38,8 +38,8 @@ stdenvNoCC.mkDerivation rec {
>        ym_info = builtins.fromJSON (builtins.readFile ./ym_info.json);
>      in
>      fetchurl {
> -      url = ym_info.ym.exe_link;
> -      sha256 = ym_info.ym.exe_sha256;
> +      url = ym_info.exe_link;
> +      sha256 = ym_info.exe_sha256;

```suggestion
      hash = ym_info.exe_sha256;
```
