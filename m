From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/stage-2-init: support nosuid/nodev mount options for /nix/store
Date: Sun, 08 Jun 2025 11:07:19 +0000
Message-ID: <406184.rc2134629584@nixpkgs.nixlore.dev>
In-Reply-To: <406184.rc2134627512@nixpkgs.nixlore.dev>
References: <406184@nixpkgs.nixlore.dev> <406184.rc2134627512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406184#discussion_r2134629584
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
> @@ -9,7 +9,7 @@
> 
> -- Create the first release note entry in this section!
> +- The `boot.readOnlyNixStore` has been removed. Control over bind mount options on `/nix/store` is now offered by the `boot.nixStoreMountOpts` option.

Good, must've checked on the wrong branch.
