From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Adopt elisp packages
Date: Mon, 22 Jul 2024 23:38:09 +0000
Message-ID: <329249.rc1687246098@nixpkgs.nixlore.dev>
In-Reply-To: <329249.rc1687241976@nixpkgs.nixlore.dev>
References: <329249@nixpkgs.nixlore.dev> <329249.rc1687241976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329249#discussion_r1687246098
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/elisp-ffi/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/elisp-ffi/default.nix
> @@ -1,9 +1,10 @@
>  {
>    lib,
> -  melpaBuild,
>    fetchFromGitHub,
> -  pkg-config,
>    libffi,
> +  melpaBuild,
> +  pkg-config,

Yeah, I also want to express that it is a nitpicking so I give my approval and use the word "ideally".
