From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] convert elisp packages to melpaBuild
Date: Sun, 07 Jan 2024 23:35:12 +0000
Message-ID: <279195.rc1444093773@nixpkgs.nixlore.dev>
In-Reply-To: <279195.patch.17611f1bfafb@nixpkgs.nixlore.dev>
References: <279195@nixpkgs.nixlore.dev> <279195.patch.17611f1bfafb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279195#discussion_r1444093773
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/git-undo/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/git-undo/default.nix
> @@ -1,25 +1,41 @@
> [...]
>    };
> +in
> +melpaBuild {
> +  inherit pname ename version src;
> +
> +  packageRequires = [
> +    emacs
> +  ];

probably not needed
