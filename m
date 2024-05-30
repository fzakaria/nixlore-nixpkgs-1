From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] doc/meta: Mention --version as a good usecase for installCheckPhase
Date: Thu, 30 May 2024 13:10:55 +0000
Message-ID: <315616.rc1620689122@nixpkgs.nixlore.dev>
In-Reply-To: <315616.rc1620631243@nixpkgs.nixlore.dev>
References: <315616@nixpkgs.nixlore.dev> <315616.rc1620631243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315616#discussion_r1620689122
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/meta.chapter.md b/doc/stdenv/meta.chapter.md
> @@ -125,17 +125,38 @@ $ cd path/to/nixpkgs
> [...]
> +```nix
> +# Say the package is git
> +stdenv.mkDerivation(finalAttrs: {
> +  pname = "git";
> +  version = "...";
> +  # ...
> +
> +  installCheckPhase = ''

> also add `doInstallCheck = true;` here as it is disabled by default

Thanks!
