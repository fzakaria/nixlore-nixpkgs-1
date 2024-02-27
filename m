From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs.pkgs.seq: stop shadowing it
Date: Tue, 27 Feb 2024 10:34:35 +0000
Message-ID: <291416.rc1504009580@nixpkgs.nixlore.dev>
In-Reply-To: <291416.rc1503568945@nixpkgs.nixlore.dev>
References: <291416@nixpkgs.nixlore.dev> <291416.rc1503568945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291416#discussion_r1504009580
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/elpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/elpa-packages.nix
> @@ -60,12 +60,6 @@ self: let
>          else super.org-transclusion;
>        rcirc-menu = markBroken super.rcirc-menu; # Missing file header
>        cl-lib = null; # builtin
> -      cl-print = null; # builtin

That commit is removed and now all three of them remain unchanged.
