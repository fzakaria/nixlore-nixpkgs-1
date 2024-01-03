From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upx: 4.2.1 -> 4.2.2
Date: Wed, 03 Jan 2024 19:53:48 +0000
Message-ID: <278548.rc1440876468@nixpkgs.nixlore.dev>
In-Reply-To: <278548.patch.5bf965b8ada4@nixpkgs.nixlore.dev>
References: <278548@nixpkgs.nixlore.dev> <278548.patch.5bf965b8ada4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278548#discussion_r1440876468
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/upx/default.nix b/pkgs/tools/compression/upx/default.nix
> @@ -27,6 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
>    meta = with lib; {
>      homepage = "https://upx.github.io/";
>      description = "The Ultimate Packer for eXecutables";
> +    changelog = "https://github.com/upx/upx/blob/${src.rev}/NEWS";

```suggestion
    changelog = "https://github.com/upx/upx/blob/${finalAttrs.src.rev}/NEWS";
```
