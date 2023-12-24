From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] orca-slicer: init at 1.8.1
Date: Sun, 24 Dec 2023 18:39:55 +0000
Message-ID: <275638.rc1435866697@nixpkgs.nixlore.dev>
In-Reply-To: <275638.patch.c52e817405b2@nixpkgs.nixlore.dev>
References: <275638@nixpkgs.nixlore.dev> <275638.patch.c52e817405b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275638#discussion_r1435866697
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bambu-studio/orca-slicer.nix b/pkgs/applications/misc/bambu-studio/orca-slicer.nix
> @@ -0,0 +1,27 @@
> +{ lib, fetchFromGitHub, makeDesktopItem, bambu-studio }:
> +let
> +
> +
> +  orca-slicer = bambu-studio.overrideAttrs (finalAttrs: previousAttrs: rec {
> +

```suggestion
  orca-slicer = bambu-studio.overrideAttrs (finalAttrs: previousAttrs: {
```
