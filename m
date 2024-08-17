From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tinyxxd: init at 1.3.5, use as default xxd
Date: Sat, 17 Aug 2024 12:09:09 +0000
Message-ID: <335277.rc1720767357@nixpkgs.nixlore.dev>
In-Reply-To: <335277.rc1720507398@nixpkgs.nixlore.dev>
References: <335277@nixpkgs.nixlore.dev> <335277.rc1720507398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335277#discussion_r1720767357
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
> @@ -368,6 +368,8 @@
>  
>  - The `shadowstack` hardening flag has been added, though disabled by default.
>  
> +- `xxd` is now provided by the `tinyxxd` package, rather than `vim`, to reduce closure size and vulnerability impact. The canonical way to reference it across all platforms is `unixtools.xxd`.

I mostly copied this from https://github.com/NixOS/nixpkgs/pull/254766, which had an even more inside baseball release note.

This note I think _does_ need to be specified, because _I_ would be surprised for about 45 seconds if `xxd` wasn't connected to Vim.
