From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/stage-2-init: support nosuid/nodev mount options for /nix/store
Date: Sun, 08 Jun 2025 10:59:22 +0000
Message-ID: <406184.rc2134627512@nixpkgs.nixlore.dev>
In-Reply-To: <406184.patch.aa3e5a273888@nixpkgs.nixlore.dev>
References: <406184@nixpkgs.nixlore.dev> <406184.patch.aa3e5a273888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406184#discussion_r2134627512
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
> @@ -9,7 +9,7 @@
> 
> -- Create the first release note entry in this section!
> +- The `boot.readOnlyNixStore` has been removed. Control over bind mount options on `/nix/store` is now offered by the `boot.nixStoreMountOpts` option.

This entry would have belonged in `nixos/doc/release-notes`, I think. Note that it got lost in [a merge](https://github.com/NixOS/nixpkgs/commit/dfaa06841267553648643850c561f61cf78aa10d#diff-300d64b8febbf8f80bf778114bd0b70a2b31705d602365a32f7b5a2857764090) anyways. cc @K900
