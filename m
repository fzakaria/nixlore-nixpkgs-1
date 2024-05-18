From: "sund3RRR" <sund3RRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] collision: fix build, update
Date: Sat, 18 May 2024 13:51:10 +0000
Message-ID: <312290.rc1605793331@nixpkgs.nixlore.dev>
In-Reply-To: <312290.rc1605793312@nixpkgs.nixlore.dev>
References: <312290@nixpkgs.nixlore.dev> <312290.rc1605793312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312290#discussion_r1605793331
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/collision/default.nix b/pkgs/applications/misc/collision/default.nix
> @@ -36,7 +49,14 @@ crystal.buildCrystalPackage rec {
>  
>    nativeBuildInputs = [ wrapGAppsHook4 pkg-config gobject-introspection gi-crystal ]

```suggestion
  nativeBuildInputs = [ wrapGAppsHook4 pkg-config gobject-introspection ]
```
