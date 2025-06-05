From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yodl: 4.03.03 -> 4.05.00
Date: Thu, 05 Jun 2025 17:36:39 +0000
Message-ID: <414128.rc2129519442@nixpkgs.nixlore.dev>
In-Reply-To: <414128.rc2128031115@nixpkgs.nixlore.dev>
References: <414128@nixpkgs.nixlore.dev> <414128.rc2128031115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414128#discussion_r2129519442
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yo/yodl/package.nix b/pkgs/by-name/yo/yodl/package.nix
> @@ -5,55 +5,77 @@
> [...]
> +    changelog = "https://gitlab.com/fbb-git/yodl/-/blob/${finalAttrs.src.tag}/yodl/changelog";
>      description = "Package that implements a pre-document language and tools to process it";
>      homepage = "https://fbb-git.gitlab.io/yodl/";
> -    license = licenses.gpl3;
> -    maintainers = with maintainers; [ pSub ];
> -    platforms = platforms.linux;
> +    mainProgram = "yodl";
> +    license = lib.licenses.agpl3Plus;

Let's ask upstream to clarify their license in the README or so.
