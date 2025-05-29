From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] workflows/check-cherry-picks: post review comments
Date: Thu, 29 May 2025 19:25:46 +0000
Message-ID: <412068.rc2114610782@nixpkgs.nixlore.dev>
In-Reply-To: <412068.rc2113882726@nixpkgs.nixlore.dev>
References: <412068@nixpkgs.nixlore.dev> <412068.rc2113882726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412068#discussion_r2114610782
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/check-cherry-picks.yml b/.github/workflows/check-cherry-picks.yml
> @@ -24,8 +25,91 @@ jobs:
>            path: trusted
>  
>        - name: Check cherry-picks
> +        id: check
>          env:
>            BASE_SHA: ${{ github.event.pull_request.base.sha }}
>            HEAD_SHA: ${{ github.event.pull_request.head.sha }}

I added the URL - I even added the `?pr=number` at the end, so that the "back to pull request" button in the top left appears ;)
