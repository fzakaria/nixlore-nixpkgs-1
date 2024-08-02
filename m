From: "FireyFly" <FireyFly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-option: rewrite as a nix script
Date: Fri, 02 Aug 2024 10:51:13 +0000
Message-ID: <313497.rc1701686869@nixpkgs.nixlore.dev>
In-Reply-To: <313497.patch.e558fe8ff4a3@nixpkgs.nixlore.dev>
References: <313497@nixpkgs.nixlore.dev> <313497.patch.e558fe8ff4a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313497#discussion_r1701686869
X-GitHub-Login: FireyFly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
> @@ -16,6 +16,8 @@
>  - `hardware.display` is a new module implementing workarounds for misbehaving monitors
>    through setting up custom EDID files and forcing kernel/framebuffer modes.
>  
> +- `nixos-option` has been rewritten to a Nix expression called by a simple bash script. This lowers our maintenance threshold, makes eval errors less verbose, adds support for flake-based configurations, desending into `attrsOf` and `listOf` submodule options, and `--show-trace`.

```suggestion
- `nixos-option` has been rewritten to a Nix expression called by a simple bash script. This lowers our maintenance threshold, makes eval errors less verbose, adds support for flake-based configurations, descending into `attrsOf` and `listOf` submodule options, and `--show-trace`.
```
