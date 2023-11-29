From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] 23.11 release notes: editing updates
Date: Wed, 29 Nov 2023 16:58:09 +0000
Message-ID: <270967.rc1409604438@nixpkgs.nixlore.dev>
In-Reply-To: <270967.rc1409586484@nixpkgs.nixlore.dev>
References: <270967@nixpkgs.nixlore.dev> <270967.rc1409586484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270967#discussion_r1409604438
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -699,46 +1330,104 @@ The module update takes care of the new config syntax and the data itself (user
> [...]
> +  where it makes sense. Use `lib.getExe' pkg "some-command"` to avoid the
> +  warning and/or select a different executable.
> +
> +### Nixpkgs Internals {#sec-release-23.11-nixpkgs-internals}
> +
> +- The use of `sourceRoot = "source";`, `sourceRoot = "source/subdir";`, and
> +  similar lines in package derivations using the default `unpackPhase` is
> +  deprecated as it requires `unpackPhase` to always produce a directory named

Actually yeah I see what you mean. I feel like we'd need a much clearer separation to make it work nicely. I guess let's just leave it the way it is for now :)
