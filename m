From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] doc/meta: Mention --version as a good usecase for installCheckPhase
Date: Thu, 30 May 2024 13:11:07 +0000
Message-ID: <315616.rc1620689479@nixpkgs.nixlore.dev>
In-Reply-To: <315616.rc1618827970@nixpkgs.nixlore.dev>
References: <315616@nixpkgs.nixlore.dev> <315616.rc1618827970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315616#discussion_r1620689479
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/meta.chapter.md b/doc/stdenv/meta.chapter.md
> @@ -125,17 +125,38 @@ $ cd path/to/nixpkgs
> [...]
> -Prefer `passthru.tests` for tests that are introduced in nixpkgs because:
> +Most programs distributed by Nixpkgs support such a `--version` flag, and it can help give confidence that the package at least got compiled properly. However, tests that are slightly non trivial will better fit into `passthru.tests`, because:
>  
>  * `passthru.tests` tests the 'real' package, independently from the environment in which it was built
> -* we can run `passthru.tests` independently
> -* `installCheckPhase` adds overhead to each build
> +* We can run and debug a `passthru.tests` independently, after the package was built (useful if it takes a long time).
> +* `installCheckPhase` adds an overhead to each build.

> it looks like we have no general consistency on whether items in bulleted lists end with a '.', but at least let's keep it consistent within the list ;)

I agree :).
