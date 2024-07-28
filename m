From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] emacs: teach elisp builders the finalAttrs pattern
Date: Sun, 28 Jul 2024 13:49:48 +0000
Message-ID: <330589.rc1694251946@nixpkgs.nixlore.dev>
In-Reply-To: <330589.rc1694111283@nixpkgs.nixlore.dev>
References: <330589@nixpkgs.nixlore.dev> <330589.rc1694111283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330589#discussion_r1694251946
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/build-support/elpa.nix b/pkgs/applications/editors/emacs/build-support/elpa.nix
> @@ -3,21 +3,24 @@
> [...]
>  
>  in
>  
> +libBuildHelper.extendMkDerivation { } genericBuild (finalAttrs:
> +
>  { pname
>  , version
>  , src

indirectly used here https://github.com/NixOS/nixpkgs/pull/330589/files#diff-73ae8b0d6ab3f94bf73f38648b4ae08138ce24ae49724306bd9aeb4daf00dbb6R36

To minimize diff, I do not change `args.src` to `src`.
