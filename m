From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libepoxy: propagate buildInputs
Date: Tue, 06 May 2025 20:25:57 +0000
Message-ID: <403479.rc2076227684@nixpkgs.nixlore.dev>
In-Reply-To: <403479.patch.f1376ca33b3a@nixpkgs.nixlore.dev>
References: <403479@nixpkgs.nixlore.dev> <403479.patch.f1376ca33b3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403479#discussion_r2076227684
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libepoxy/package.nix b/pkgs/by-name/li/libepoxy/package.nix
> @@ -55,7 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
>      python3
>    ];
>  
> -  buildInputs =
> +  propagatedBuildInputs =
>      lib.optionals (x11Support && !stdenv.hostPlatform.isDarwin) [
>        libGL

```suggestion
      libGL
      libX11
```
