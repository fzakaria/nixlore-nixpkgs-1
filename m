From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ueviewer: add missing deps
Date: Sat, 26 Apr 2025 15:30:57 +0000
Message-ID: <400202.rc2061404002@nixpkgs.nixlore.dev>
In-Reply-To: <400202.patch.a4b3b9d9e620@nixpkgs.nixlore.dev>
References: <400202@nixpkgs.nixlore.dev> <400202.patch.a4b3b9d9e620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400202#discussion_r2061404002
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ue/ueviewer/package.nix b/pkgs/by-name/ue/ueviewer/package.nix
> @@ -4,9 +4,11 @@
>    fetchFromGitHub,
>    fetchpatch,
>    unstableGitUpdater,
> +  libGL,
>    libpng,
>    perl,
>    SDL2,
> +  xorg,

```suggestion
  libX11,
  perl,
  SDL2,
```
