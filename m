From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wtfutil: rename wtf to wtfutil
Date: Mon, 03 Mar 2025 17:10:00 +0000
Message-ID: <386150.rc1977879844@nixpkgs.nixlore.dev>
In-Reply-To: <386150.patch.6cbe4bd3ade9@nixpkgs.nixlore.dev>
References: <386150@nixpkgs.nixlore.dev> <386150.patch.6cbe4bd3ade9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386150#discussion_r1977879844
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
> @@ -183,6 +183,8 @@
>  
>  - `ast-grep` remove `sg` command to prevent conflict with `sg` command from shadow-utils. If you need legacy sg command compatibility with old code, you can use `ast-grep.override { enableLegacySg = true; }`
>  
> +- rename package `wtf` to `wtfutil`.
> +

I think that you want to add an entry in `pkgs/top-level/aliases.nix` too.
