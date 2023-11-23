From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfs_2_1: init at 2.1.13
Date: Thu, 23 Nov 2023 16:41:33 +0000
Message-ID: <269452.rc1403594183@nixpkgs.nixlore.dev>
In-Reply-To: <269452.rc1403539722@nixpkgs.nixlore.dev>
References: <269452@nixpkgs.nixlore.dev> <269452.rc1403539722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269452#discussion_r1403594183
X-GitHub-Login: adamcstephens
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

I don't love `superStable` either. If we're going to be supporting 2.1 long term, would it make more sense to put the versions in the attribute name? e.g. `zfs_2_1` as we do elsewhere?
