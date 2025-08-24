From: "kfiz" <kfiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] emacs-macport: 29.4 -> 30.1
Date: Sun, 24 Aug 2025 22:27:20 +0000
Message-ID: <393512.rc2296833812@nixpkgs.nixlore.dev>
In-Reply-To: <393512.patch.c1db941fdba4@nixpkgs.nixlore.dev>
References: <393512@nixpkgs.nixlore.dev> <393512.patch.c1db941fdba4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393512#discussion_r2296833812
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
> @@ -13,7 +13,7 @@
>    Xaw3d,
>    acl,
>    alsa-lib,
> -  apple-sdk,
> +  apple-sdk_14,

@juuyokka is `apple-sdk_14` the minimum sdk version that is needed for this?
