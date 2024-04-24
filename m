From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux_xanmod, linux_xanmod_latest: 2024-04-22
Date: Wed, 24 Apr 2024 12:41:24 +0000
Message-ID: <306510.rc1577816776@nixpkgs.nixlore.dev>
In-Reply-To: <306510.patch.ddf4c3d5dce5@nixpkgs.nixlore.dev>
References: <306510@nixpkgs.nixlore.dev> <306510.patch.ddf4c3d5dce5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306510#discussion_r1577816776
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
> @@ -45,6 +47,9 @@ let
>        HZ = freeform "250";
>        HZ_250 = yes;
>        HZ_1000 = no;
> +
> +      # Disable writeback throttling by default

```suggestion
      # Disable writeback throttling by default
```
I guess CI complains about this whitespace
