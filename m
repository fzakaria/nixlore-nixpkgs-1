From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/bcachefs: soft-deprecate 'linuxPackages_testing_bcachefs'
Date: Sat, 18 Nov 2023 15:27:23 +0000
Message-ID: <267640.rc1398226946@nixpkgs.nixlore.dev>
In-Reply-To: <267640.patch.05b651843ef1@nixpkgs.nixlore.dev>
References: <267640@nixpkgs.nixlore.dev> <267640.patch.05b651843ef1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267640#discussion_r1398226946
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -30,6 +30,9 @@
>  
>  [`sudo-rs`]: https://github.com/memorysafety/sudo-rs/
>  
> +- `linuxPackages_testing_bcachefs` is now soft-deprecated by `linuxPackages_testing`.
> +  - Please consider changing your NixOS configuration's `boot.kernelPackages` to `linuxPackages_testing`.

```suggestion
  - Please consider changing your NixOS configuration's `boot.kernelPackages` to `linuxPackages_testing` until a stable kernel with bcachefs support is released.
```
