From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postsrsd: 1.12 -> 2.0.10 + corresponding service changes
Date: Sat, 26 Apr 2025 12:15:35 +0000
Message-ID: <397316.rc2061273493@nixpkgs.nixlore.dev>
In-Reply-To: <397316.patch.d1e920fc3778@nixpkgs.nixlore.dev>
References: <397316@nixpkgs.nixlore.dev> <397316.patch.d1e920fc3778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397316#discussion_r2061273493
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2505.section.md b/doc/release-notes/rl-2505.section.md
> @@ -54,6 +54,10 @@
>    The hook can be disabled by providing `dontCheckForBrokenSymlinks = true;` as an argument to `mkDerivation`.
>    For more information, [check the docs](https://nixos.org/manual/nixpkgs/unstable/#no-broken-symlinks.sh) or [see this PR](https://github.com/NixOS/nixpkgs/pull/370750).
>  
> +- `postsrsd` upgraded to `>= 2.0.0`, with some different behaviors and
> +  configuration settings. Notably, it now defaults to listening on a socket
> +  rather than a port. See [Migrating from version 1.x](https://github.com/roehling/postsrsd?tab=readme-ov-file#migrating-from-version-1x) and [Postfix Setup](https://github.com/roehling/postsrsd?tab=readme-ov-file#postfix-setup) for details.

Nit: should this use a pinned version to prevent the links potentially breaking in future?

```suggestion
  rather than a port. See [Migrating from version 1.x](https://github.com/roehling/postsrsd/blob/2.0.10/README.rst#migrating-from-version-1x) and [Postfix Setup](https://github.com/roehling/postsrsd/blob/2.0.10/README.rst#postfix-setup) for details.
```
