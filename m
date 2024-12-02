From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci: add mergify rules for nixpkgs
Date: Mon, 02 Dec 2024 02:08:44 +0000
Message-ID: <360340.rc1865124303@nixpkgs.nixlore.dev>
In-Reply-To: <360340.rc1864996796@nixpkgs.nixlore.dev>
References: <360340@nixpkgs.nixlore.dev> <360340.rc1864996796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360340#discussion_r1865124303
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.mergify.yml b/.mergify.yml
> @@ -0,0 +1,23 @@
> [...]
> +      - check-success=Process
> +      - check-success=Request
> +      - check-success=Tag
> +      - check-success=editorconfig-check
> +      - check-success=label-pr
> +      - check-success=nix-files-parseable-check
> +      - check-success=nixfmt-check
> +      - check-success=nixpkgs-vet

Nixfmt is probably fine, but I have seen some cases where nixpkgs-vet fails (like https://github.com/NixOS/nixpkgs/pull/332242)

A human reviewer/commiter is still needed to add the PR to the merge queue.
