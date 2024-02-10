From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastfetch: 2.7.1 -> 2.8.3
Date: Sat, 10 Feb 2024 23:55:32 +0000
Message-ID: <287671.rc1485372243@nixpkgs.nixlore.dev>
In-Reply-To: <287671.patch.2ca126346313@nixpkgs.nixlore.dev>
References: <287671@nixpkgs.nixlore.dev> <287671.patch.2ca126346313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287671#discussion_r1485372243
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fastfetch/default.nix b/pkgs/tools/misc/fastfetch/default.nix
> @@ -95,7 +95,7 @@ stdenv.mkDerivation (finalAttrs: {
>      xorg.libXau
>      xorg.libXdmcp
>      xorg.libXext
> -  ] ++ lib.optionals (x11Support && (!stdenv.isDarwin))  [
> +  ] ++ lib.optionals (x11Support && (!stdenv.isDarwin)) [
>      xfce.xfconf
>    ] ++ lib.optionals stdenv.isDarwin (with darwin.apple_sdk_11_0.frameworks; [
>      Apple80211

```suggestion
    Apple80211
    AppKit
    AVFoundation
```
