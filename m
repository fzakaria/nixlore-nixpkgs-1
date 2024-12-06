From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] dev86: unstable-2022-07-19 -> unstable-2024-03-28
Date: Fri, 06 Dec 2024 01:44:50 +0000
Message-ID: <361439.rc1872454949@nixpkgs.nixlore.dev>
In-Reply-To: <361439.patch.6242332e2646@nixpkgs.nixlore.dev>
References: <361439@nixpkgs.nixlore.dev> <361439.patch.6242332e2646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361439#discussion_r1872454949
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/dev86/package.nix b/pkgs/by-name/de/dev86/package.nix
> @@ -1,17 +1,18 @@
> [...]
> -, fetchFromGitHub
> +, fetchFromGitea
>  }:
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "dev86";
> -  version = "unstable-2022-07-19";
> +  version = "unstable-2024-03-28";

```suggestion
  version = "0-unstable-2024-03-28";
```
