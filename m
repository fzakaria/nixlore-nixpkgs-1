From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/haskell: Dedup and edit justStaticExecutables
Date: Wed, 12 Jun 2024 10:50:58 +0000
Message-ID: <319298.rc1636241488@nixpkgs.nixlore.dev>
In-Reply-To: <319298.patch.ce81cf0ee12f@nixpkgs.nixlore.dev>
References: <319298@nixpkgs.nixlore.dev> <319298.patch.ce81cf0ee12f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319298#discussion_r1636241488
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/haskell.section.md b/doc/languages-frameworks/haskell.section.md
> @@ -929,10 +929,12 @@ for this to work.
>    Haskell dependencies, but will still link dynamically against libc, GMP and
>    other system library dependencies.
>  
> -  If the library being built or its dependencies use their Cabal-generated
> +  If a library or its dependencies use their Cabal-generated

IIRC the doc team recommends a single line per sentence, so that we don't have to reflow. I haven't done the reflowing to keep the diff readable.
