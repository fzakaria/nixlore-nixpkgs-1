From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lasso: fix build with gcc14
Date: Sat, 17 May 2025 13:32:59 +0000
Message-ID: <407938.rc2094124546@nixpkgs.nixlore.dev>
In-Reply-To: <407938.patch.37385d91928f@nixpkgs.nixlore.dev>
References: <407938@nixpkgs.nixlore.dev> <407938.patch.37385d91928f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407938#discussion_r2094124546
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lasso/fix-gcc14-incompatible-pointer.diff b/pkgs/by-name/la/lasso/fix-gcc14-incompatible-pointer.diff
> @@ -0,0 +1,53 @@
> [...]
> ++#endif
> ++				 )
> ++{
> + 		*(int*)userData = error->code;
> + }
> +
> +--
> +2.49.0

Is this part of the patch? I dont see it on this version: https://sources.debian.org/src/lasso/2.8.2-9/debian/patches/0001-misc-adjust-to-structured-error-callback-argument-ch.patch/
