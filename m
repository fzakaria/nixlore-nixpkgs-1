From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydra: 2024-10-24 -> 2024-11-25
Date: Mon, 25 Nov 2024 21:25:07 +0000
Message-ID: <359070.rc1857365105@nixpkgs.nixlore.dev>
In-Reply-To: <359070.patch.1214866c978d@nixpkgs.nixlore.dev>
References: <359070@nixpkgs.nixlore.dev> <359070.patch.1214866c978d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359070#discussion_r1857365105
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hydra/package.nix b/pkgs/by-name/hy/hydra/package.nix
> @@ -206,9 +206,13 @@ stdenv.mkDerivation (finalAttrs: {
>    '';
>  
>    enableParallelBuilding = true;

```suggestion
```
