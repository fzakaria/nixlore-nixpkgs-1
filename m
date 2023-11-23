From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfs_2_1: init at 2.1.13
Date: Thu, 23 Nov 2023 17:19:09 +0000
Message-ID: <269452.rc1403621097@nixpkgs.nixlore.dev>
In-Reply-To: <269452.rc1403539722@nixpkgs.nixlore.dev>
References: <269452@nixpkgs.nixlore.dev> <269452.rc1403539722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269452#discussion_r1403621097
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/zfs.nix b/nixos/tests/zfs.nix
> @@ -193,6 +196,10 @@ let
>  
>  in {
>  
> +  superstable = makeZfsTest "superstable" {
> +    zfsSuffix = "SuperStable";
> +  };

I'm not changing to `zfsStable` to `zfs_2_1` FWIW BTW. That's the responsibility of the new maintainers of ZFS.
