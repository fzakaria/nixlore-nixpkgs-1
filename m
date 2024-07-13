From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Elisp updates
Date: Sat, 13 Jul 2024 18:45:28 +0000
Message-ID: <325055.rc1676879399@nixpkgs.nixlore.dev>
In-Reply-To: <325055.rc1676860111@nixpkgs.nixlore.dev>
References: <325055@nixpkgs.nixlore.dev> <325055.rc1676860111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325055#discussion_r1676879399
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
> @@ -15,8 +15,6 @@ in
>  
>    agda2-mode = callPackage ./manual-packages/agda2-mode { };
>  
> -  beancount = callPackage ./manual-packages/beancount { };

It is on NonGNU ELPA: https://elpa.nongnu.org/nongnu/beancount.html

https://github.com/NixOS/nixpkgs/pull/325055/files#diff-feb07e0cf8a541b8fcc5b0a76d87bd9d37cdc81709e778f9de14370f4be69542R215
