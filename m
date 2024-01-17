From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] bcachefs: update comments, release-notes, only use IFS for bcachefs, update bcachefs-tools and module
Date: Wed, 17 Jan 2024 07:58:35 +0000
Message-ID: <279852.rc1454871617@nixpkgs.nixlore.dev>
In-Reply-To: <279852.rc1454868938@nixpkgs.nixlore.dev>
References: <279852@nixpkgs.nixlore.dev> <279852.rc1454868938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279852#discussion_r1454871617
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -478,6 +478,7 @@ let
>  
>        BTRFS_FS_POSIX_ACL = yes;
>  
> +      # FIXME: Make these by default 'yes' when LTS kernel (default) is at least version 6.7

I think we can drop the comment. The `whenAtLeast` makes it clear when we can get rid of the condition.
 
```suggestion
```
