From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] SDL2_image_2_0: drop
Date: Sun, 20 Apr 2025 14:15:13 +0000
Message-ID: <400338.rc2051733946@nixpkgs.nixlore.dev>
In-Reply-To: <400338.patch.8a6d7844ef50@nixpkgs.nixlore.dev>
References: <400338@nixpkgs.nixlore.dev> <400338.patch.8a6d7844ef50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400338#discussion_r2051733946
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/SDL2_image/package.nix b/pkgs/by-name/sd/SDL2_image/package.nix
> @@ -15,6 +15,7 @@
>    zlib,
>    # Boolean flags
>    ## Darwin headless will hang when trying to run the SDL test program
> +  enableSTB ? true,

```suggestion
  enableSTB ? true,
    ## Darwin headless will hang when trying to run the SDL test program
```
This is confusing ordering
