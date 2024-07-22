From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qdl: unstable-2023-04-11 -> unstable-2024-06-10
Date: Mon, 22 Jul 2024 01:49:47 +0000
Message-ID: <328535.rc1685872699@nixpkgs.nixlore.dev>
In-Reply-To: <328535.patch.c6f75700a5b2@nixpkgs.nixlore.dev>
References: <328535@nixpkgs.nixlore.dev> <328535.patch.c6f75700a5b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328535#discussion_r1685872699
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/qdl/default.nix b/pkgs/tools/misc/qdl/default.nix
> @@ -4,21 +4,22 @@
> [...]
>  , systemd
> +, libusb1
>  }:
>  
>  stdenv.mkDerivation {
>    pname   = "qdl";
> -  version = "unstable-2023-04-11";
> +  version = "unstable-2024-07-20";

```suggestion
  version = "1.0-unstable-2024-06-10";
```

The date should reflect when the last change as, i.e. the date of commit https://github.com/linux-msm/qdl/commit/cbd46184d33af597664e08aff2b9181ae2f87aa6
