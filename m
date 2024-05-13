From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maa-assistant-arknights: add dependency EmulatorExtras
Date: Mon, 13 May 2024 08:19:54 +0000
Message-ID: <311279.rc1598063452@nixpkgs.nixlore.dev>
In-Reply-To: <311279.patch.bfb5db26d026@nixpkgs.nixlore.dev>
References: <311279@nixpkgs.nixlore.dev> <311279.patch.bfb5db26d026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311279#discussion_r1598063452
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maa-assistant-arknights/package.nix b/pkgs/by-name/ma/maa-assistant-arknights/package.nix
> @@ -31,6 +37,8 @@ stdenv.mkDerivation (finalAttr: {
>  
>    # https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=maa-assistant-arknights
>    postPatch = ''
> +    cp -r ${emulator-extras}/* ./3rdparty/EmulatorExtras

```
cp: target './3rdparty/EmulatorExtras': No such file or directory
```
