From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: add documentation for `pkgs.{substitute,substituteAll,substituteAllFiles}`
Date: Sun, 28 Jul 2024 22:59:40 +0000
Message-ID: <326383.rc1694353871@nixpkgs.nixlore.dev>
In-Reply-To: <326383.rc1694317990@nixpkgs.nixlore.dev>
References: <326383@nixpkgs.nixlore.dev> <326383.rc1694317990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326383#discussion_r1694353871
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/packages/build-support.md b/doc/packages/build-support.md
> @@ -0,0 +1,92 @@
> [...]
> +{
> +  substituteAll,
> +  bash,
> +  hello,
> +}:
> +substituteAll {
> +  src = ./say-goodbye.sh;
> +  inherit bash hello;

I'd love more explanation here if you have time -- shouldn't `greeting = "goodbye";` also go into `env` by the same logic?
