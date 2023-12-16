From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Sat, 16 Dec 2023 00:34:00 +0000
Message-ID: <272380.rc1428610761@nixpkgs.nixlore.dev>
In-Reply-To: <272380.patch.7754e3541d9a@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev> <272380.patch.7754e3541d9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#discussion_r1428610761
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/freenet/default.nix b/pkgs/applications/networking/p2p/freenet/default.nix
> @@ -1,5 +1,5 @@
>  { lib, stdenv, fetchurl, fetchFromGitHub, jdk, jre, gradle, bash, coreutils
> -, substituteAll, nixosTests, perl, fetchpatch, writeText }:
> +, substituteAll, nixosTests, fetchpatch  }:

```suggestion
, substituteAll, nixosTests, fetchpatch }:
```
