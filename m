From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-option: rewrite as a nix script
Date: Mon, 29 Jul 2024 17:28:44 +0000
Message-ID: <313497.rc1695603580@nixpkgs.nixlore.dev>
In-Reply-To: <313497.patch.e558fe8ff4a3@nixpkgs.nixlore.dev>
References: <313497@nixpkgs.nixlore.dev> <313497.patch.e558fe8ff4a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313497#discussion_r1695603580
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
> @@ -16,6 +16,8 @@
>  - `hardware.display` is a new module implementing workarounds for misbehaving monitors
>    through setting up custom EDID files and forcing kernel/framebuffer modes.
>  
> +- `nixos-option` has been rewritten to a Nix expression called by a simple bash script. This lowers our maintenance threshold, makes eval errors less verbose, and adds support for descending into `attrsOf` and `listOf` submodule options, and `--show-trace` support.

Forgot to mention flakes
