From: "alejandrosame" <alejandrosame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] 23.11 release notes: editing updates
Date: Wed, 29 Nov 2023 16:54:26 +0000
Message-ID: <270967.rc1409599223@nixpkgs.nixlore.dev>
In-Reply-To: <270967.rc1409586484@nixpkgs.nixlore.dev>
References: <270967@nixpkgs.nixlore.dev> <270967.rc1409586484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270967#discussion_r1409599223
X-GitHub-Login: alejandrosame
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

After all the cleanup, I see them either as breaking changes or other notable changes, so I'll move them and update outline and the TOC. I think we can still do better on how to better segment the release notes, but I'll put those efforts going into the future into the autogeneration and then the discussion can move into proper tagging of the documentation of changes.
