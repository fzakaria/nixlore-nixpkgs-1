From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci: add mergify rules for nixpkgs
Date: Sun, 01 Dec 2024 11:37:49 +0000
Message-ID: <360340.rc1864861582@nixpkgs.nixlore.dev>
In-Reply-To: <360340.patch.8de3e9040f12@nixpkgs.nixlore.dev>
References: <360340@nixpkgs.nixlore.dev> <360340.patch.8de3e9040f12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360340#discussion_r1864861582
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.mergify.yml b/.mergify.yml
> @@ -0,0 +1,23 @@
> [...]
> +      - check-success=Request
> +      - check-success=Tag
> +      - check-success=editorconfig-check
> +      - check-success=label-pr
> +      - check-success=nix-files-parseable-check
> +      - check-success=nixfmt-check
> +      - check-success=nixpkgs-vet
> +    merge_method: rebase

Why rebase? Rebasing gets rid of the signature and recreates the commit with entirely new hash.
