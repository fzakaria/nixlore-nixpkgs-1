From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Ensure all jobset attributes evaluate, and check that in CT
Date: Sun, 03 Dec 2023 09:27:00 +0000
Message-ID: <269356.rc1413033751@nixpkgs.nixlore.dev>
In-Reply-To: <269356.patch.d412d72d693d@nixpkgs.nixlore.dev>
References: <269356@nixpkgs.nixlore.dev> <269356.patch.d412d72d693d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269356#discussion_r1413033751
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-outpaths.nix b/pkgs/top-level/release-outpaths.nix
> @@ -0,0 +1,87 @@
> +#!/usr/bin/env nix-shell
> +# When using as a callable script, passing `--argstr path some/path` overrides $PWD.
> +#!nix-shell -p nix -i "nix-env -qaP --no-name --out-path --arg checkMeta true -f pkgs/top-level/release-outpaths.nix"

How do you take advantage of parallelization in this code using the information from above? Or is this still to be done? I am asking because of nixpkgs-review.
