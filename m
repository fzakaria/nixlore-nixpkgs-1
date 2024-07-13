From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Elisp updates
Date: Sat, 13 Jul 2024 17:05:31 +0000
Message-ID: <325055.rc1676860111@nixpkgs.nixlore.dev>
In-Reply-To: <325055.patch.3a522fd76545@nixpkgs.nixlore.dev>
References: <325055@nixpkgs.nixlore.dev> <325055.patch.3a522fd76545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325055#discussion_r1676860111
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
> @@ -15,8 +15,6 @@ in
>  
>    agda2-mode = callPackage ./manual-packages/agda2-mode { };
>  
> -  beancount = callPackage ./manual-packages/beancount { };

I cannot find `beancount` on GNU ELPA or GNU-devel ELPA.
