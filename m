From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/labels: label stale issues
Date: Wed, 25 Jun 2025 13:51:23 +0000
Message-ID: <419878.rc2166775335@nixpkgs.nixlore.dev>
In-Reply-To: <419878.rc2166750560@nixpkgs.nixlore.dev>
References: <419878@nixpkgs.nixlore.dev> <419878.rc2166750560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419878#discussion_r2166775335
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
> @@ -30,7 +30,7 @@ concurrency:
>  # Labels will most likely not exist in forks, yet. For this case,
>  # we add the issues permission only here.
>  permissions:
> -  issues: write # needed to create *new* labels
> +  issues: write

> 1. Unless there's a particularly surprising behaviour, we generally don't describe what something from github's API does; if you want to know that you are better off reading GitHub's docs than our comments 😁 [↩](#user-content-fnref-1-f3a57fc7d884caeee275e32cf1ae47ec)

Funny because I just copied a piece of the docs in *this* PR in a comment :D
