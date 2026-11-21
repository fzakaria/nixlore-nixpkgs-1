From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs: Allow passing `{host,build}Platform` directly + Nixpkgs fn docs
Date: Sat, 21 Nov 2026 15:34:52 +0000
Message-ID: <324614.rc4653410278@nixpkgs.nixlore.dev>
In-Reply-To: <324614.rc4613888721@nixpkgs.nixlore.dev>
References: <324614@nixpkgs.nixlore.dev> <324614.rc4613888721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324614#discussion_r4653410278
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/using/as-a-function.chapter.md b/doc/using/as-a-function.chapter.md
> @@ -103,12 +103,15 @@ pkgs.hello
>  These parameters existed before [`hostPlatform` and `buildPlatform`](#sec-nixpkgs-arguments-platforms) were introduced.
>  They are still supported, but are not recommended for new code.
>  
> -The main difference is that these parameters default to [`builtins.currentSystem`], which is not recommended for pure code.
> +The main difference is that these parameters default to [`builtins.currentSystem`], which does not work for pure code.

Energy would be better spent on docs that aren't for the legacy args.
