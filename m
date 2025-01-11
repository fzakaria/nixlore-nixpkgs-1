From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add a reference to review threads in PR template
Date: Sat, 11 Jan 2025 11:43:50 +0000
Message-ID: <357528.rc1911970235@nixpkgs.nixlore.dev>
In-Reply-To: <357528.patch.e6e0fd733e9d@nixpkgs.nixlore.dev>
References: <357528@nixpkgs.nixlore.dev> <357528.patch.e6e0fd733e9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357528#discussion_r1911970235
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/PULL_REQUEST_TEMPLATE.md b/.github/PULL_REQUEST_TEMPLATE.md
> @@ -46,5 +46,7 @@ Reviewing guidelines: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.m
>  
>  Add a :+1: [reaction] to [pull requests you find important].
>  
> +Drop a message in [this thread](https://discourse.nixos.org/t/prs-ready-for-review/) to ask for a review, or in [this one](https://discourse.nixos.org/t/prs-already-reviewed/) if you think this PR is ready to be merged!
> +

Should this target everyone reading the PR description or just the author? If the latter, then maybe it should be in a html comment.
