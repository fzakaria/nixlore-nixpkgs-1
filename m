From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: pin to cython_0
Date: Thu, 18 Apr 2024 09:07:53 +0000
Message-ID: <302358.rc1570324305@nixpkgs.nixlore.dev>
In-Reply-To: <302358.patch.a15db4f879ed@nixpkgs.nixlore.dev>
References: <302358@nixpkgs.nixlore.dev> <302358.patch.a15db4f879ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302358#discussion_r1570324305
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/ceph/default.nix b/pkgs/tools/filesystems/ceph/default.nix
> @@ -270,7 +270,8 @@ let
>      ceph-common
>  
>      # build time
> -    cython
> +    # currently, building with cython v3 is broken

```suggestion
```
