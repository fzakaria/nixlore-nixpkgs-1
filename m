From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci: add mergify rules for nixpkgs
Date: Mon, 02 Dec 2024 02:12:08 +0000
Message-ID: <360340.rc1865126065@nixpkgs.nixlore.dev>
In-Reply-To: <360340.rc1864996519@nixpkgs.nixlore.dev>
References: <360340@nixpkgs.nixlore.dev> <360340.rc1864996519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360340#discussion_r1865126065
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.mergify.yml b/.mergify.yml
> @@ -0,0 +1,23 @@
> [...]
> +      - check-success=editorconfig-check
> +      - check-success=label-pr
> +      - check-success=nix-files-parseable-check
> +      - check-success=nixfmt-check
> +      - check-success=nixpkgs-vet
> +    merge_method: rebase
> +    # queue up to 5 pull requests at a time
> +    batch_size: 5

Well as commiters most of us just wait for a PR to complete the CI process and then merge. With mergify this process can speed up a lot potentially, multiple reviewers adding multiple PRs to the queue. 


Anyways, I guess we could give it a shot as an initial value, raise it if need arises later.
