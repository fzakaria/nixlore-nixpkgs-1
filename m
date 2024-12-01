From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] handheld-daemon: 3.4.1 -> 3.6.1
Date: Sun, 01 Dec 2024 15:01:53 +0000
Message-ID: <359282.rc1864921904@nixpkgs.nixlore.dev>
In-Reply-To: <359282.patch.efc130177781@nixpkgs.nixlore.dev>
References: <359282@nixpkgs.nixlore.dev> <359282.patch.efc130177781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359282#discussion_r1864921904
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/handheld-daemon/package.nix b/pkgs/by-name/ha/handheld-daemon/package.nix
> @@ -46,6 +49,7 @@ python3.pkgs.buildPythonApplication rec {
>  
>    postInstall = ''
>      install -Dm644 $src/usr/lib/udev/rules.d/83-hhd.rules -t $out/lib/udev/rules.d/
> +    install -Dm644 $src/usr/lib/udev/hwdb.d/83-hhd.hwdb -t $out/lib/udev/hwdb.d/
>    '';
>  
>    meta = with lib; {

```suggestion
  meta = {
```
