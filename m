From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ci: add keep-sorted workflow; format and sort top-level/python-packages.nix
Date: Mon, 24 Mar 2025 14:13:27 +0000
Message-ID: <391087.rc2010268570@nixpkgs.nixlore.dev>
In-Reply-To: <391087.rc2010258536@nixpkgs.nixlore.dev>
References: <391087@nixpkgs.nixlore.dev> <391087.rc2010258536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391087#discussion_r2010268570
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.git-blame-ignore-revs b/.git-blame-ignore-revs
> @@ -241,3 +241,6 @@ e0fe216f4912dd88a021d12a44155fd2cfeb31c8
>  
>  # nixos/iso-image.nix: nixfmt
>  da9a092c34cef6947d7aee2b134f61df45171631
> +
> +# python-packages: format with nixfmt-rfc-style
> +5f6f5e13ae0b6960cbf1be8aeb3d0048285a08d1

Done in https://github.com/NixOS/nixpkgs/pull/392717
