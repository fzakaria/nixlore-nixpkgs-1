From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] emacsPackages: fix build for a few hundred packages
Date: Mon, 23 Sep 2024 18:07:21 +0000
Message-ID: <343925.rc1771878149@nixpkgs.nixlore.dev>
In-Reply-To: <343925.rc1771866639@nixpkgs.nixlore.dev>
References: <343925@nixpkgs.nixlore.dev> <343925.rc1771866639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343925#discussion_r1771878149
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
> @@ -733,6 +733,9 @@ let
>            })
>            else super.osx-dictionary;
>  
> +        # https://github.com/skeeto/at-el/issues/9

Upstrem responsed after I created this PR.  I do not have time to check and verify the fix yet.  I will do that later if no one does.

BTW, this is the only pending fix needed to be checked and verified for now.
