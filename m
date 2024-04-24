From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] appimageTools.wrapAppImage: remove version from `pname`
Date: Wed, 24 Apr 2024 11:22:24 +0000
Message-ID: <271071.rc1577722050@nixpkgs.nixlore.dev>
In-Reply-To: <271071.patch.985aa8174d94@nixpkgs.nixlore.dev>
References: <271071@nixpkgs.nixlore.dev> <271071.patch.985aa8174d94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271071#discussion_r1577722050
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/p3x-onenote/default.nix b/pkgs/applications/office/p3x-onenote/default.nix
> @@ -1,8 +1,9 @@
>  { lib, stdenv, appimageTools, desktop-file-utils, fetchurl }:
>  
>  let
> +  pname = "p3x-onenote";
>    version = "2023.4.117";
> -  name = "p3x-onenote-${version}";
> +  #name = "p3x-onenote-${version}";

```suggestion
```
