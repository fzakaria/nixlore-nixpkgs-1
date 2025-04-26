From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ueviewer: add missing deps
Date: Sat, 26 Apr 2025 15:31:29 +0000
Message-ID: <400202.rc2061404167@nixpkgs.nixlore.dev>
In-Reply-To: <400202.patch.a4b3b9d9e620@nixpkgs.nixlore.dev>
References: <400202@nixpkgs.nixlore.dev> <400202.patch.a4b3b9d9e620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400202#discussion_r2061404167
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ue/ueviewer/package.nix b/pkgs/by-name/ue/ueviewer/package.nix
> @@ -63,6 +65,8 @@ gccStdenv.mkDerivation (finalAttrs: {
>      ]
>      ++ lib.optionals (!gccStdenv.hostPlatform.isDarwin) [
>        SDL2
> +      libGL
> +      xorg.libX11

```suggestion
      libGL
      libX11
      SDL2
```
