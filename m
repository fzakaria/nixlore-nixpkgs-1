From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: escape initdbArgs
Date: Sun, 29 Sep 2024 19:12:12 +0000
Message-ID: <345341.rc1780143205@nixpkgs.nixlore.dev>
In-Reply-To: <345341.patch.11d1f8776c7b@nixpkgs.nixlore.dev>
References: <345341@nixpkgs.nixlore.dev> <345341.patch.11d1f8776c7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345341#discussion_r1780143205
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
> @@ -569,6 +569,8 @@
> 
>  - `restic` module now has an option for inhibiting system sleep while backups are running, defaulting to off (not inhibiting sleep), available as [`services.restic.backups.<name>.inhibitsSleep`](#opt-services.restic.backups._name_.inhibitsSleep).
> 
> +- The arguments from [](#opt-services.postgresql.initdbArgs) now get shell-escaped.

The `[]` looks odd, is it correct?

I tried to build the docs to see whether that would give an error... but I can't even build the docs, it just says something like `error: file 'nixos-config' was not found in the Nix search path`. Not sure whether I'm supposed to build the docs when not on NixOS at all.
