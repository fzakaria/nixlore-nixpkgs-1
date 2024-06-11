From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/passthru: improve sanctioned use of installCheckPhase
Date: Tue, 11 Jun 2024 19:29:52 +0000
Message-ID: <319087.rc1635382964@nixpkgs.nixlore.dev>
In-Reply-To: <319087.patch.cf39d24e8afc@nixpkgs.nixlore.dev>
References: <319087@nixpkgs.nixlore.dev> <319087.patch.cf39d24e8afc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319087#discussion_r1635382964
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/passthru.chapter.md b/doc/stdenv/passthru.chapter.md
> @@ -104,9 +104,9 @@ stdenv.mkDerivation (finalAttrs: {
>  
>  However, tests that are non-trivial will better fit into `passthru.tests` because they:
>  
> -- Access the package as consumers would, independently from the environment in which it was built
> +- Access the package as consumers would, e.g. the environment setup up the way `mkDerivation` or `environment.systemPackages` would.

I'm not sure `mkDerivation` makes sense to me here
