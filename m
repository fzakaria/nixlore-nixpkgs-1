From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubefetch: init at 0.7.2
Date: Sat, 18 May 2024 21:27:36 +0000
Message-ID: <312735.rc1605899382@nixpkgs.nixlore.dev>
In-Reply-To: <312735.r2064951525@nixpkgs.nixlore.dev>
References: <312735@nixpkgs.nixlore.dev> <312735.r2064951525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312735#discussion_r1605899382
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/kubefetch/default.nix b/pkgs/tools/misc/kubefetch/default.nix
> @@ -0,0 +1,31 @@
> +{
> +  stdenv,
> +  lib,

```suggestion
  lib,
```
