From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove Perl-based switch-to-configuration
Date: Wed, 11 Jun 2025 11:59:02 +0000
Message-ID: <414882.rc2139951535@nixpkgs.nixlore.dev>
In-Reply-To: <414882.patch.c59d4343f9b1@nixpkgs.nixlore.dev>
References: <414882@nixpkgs.nixlore.dev> <414882.patch.c59d4343f9b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414882#discussion_r2139951535
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
> @@ -4,6 +4,8 @@
> 
> +- The Perl implementation of the `switch-to-configuration` program is removed. All switchable systems now use the Rust rewrite. Any prior usage of `system.switch.enableNg` must now be removed.

Does this count as a release highlight? For the vast majority of users it’ll be no change at all. I think this can go in the breaking changes section instead, maybe with a call‐out to please report any remaining issues for anyone who has explicitly disabled it.
