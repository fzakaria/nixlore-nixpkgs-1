From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] workflows/check-cherry-picks: post review comments
Date: Fri, 30 May 2025 17:28:01 +0000
Message-ID: <412068.rc2116307240@nixpkgs.nixlore.dev>
In-Reply-To: <412068@nixpkgs.nixlore.dev>
References: <412068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412068#discussion_r2116307240
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/reviews.yml b/.github/workflows/reviews.yml
> @@ -0,0 +1,26 @@
> [...]
> +    types: [dismissed]
> +
> +permissions:
> +  pull-requests: write
> +
> +jobs:
> +  cherry-pick:
> +    name: Resolve dismissed CI reviews

```suggestion
    name: Minimize "dismissed" CI reviews as "resolved"
```
