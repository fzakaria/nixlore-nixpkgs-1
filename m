From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/README.md: encourage notifying maintainers
Date: Tue, 01 Jul 2025 06:49:15 +0000
Message-ID: <421387.rc2176570521@nixpkgs.nixlore.dev>
In-Reply-To: <421387.patch.9ff638701ea5@nixpkgs.nixlore.dev>
References: <421387@nixpkgs.nixlore.dev> <421387.patch.9ff638701ea5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421387#discussion_r2176570521
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/README.md b/maintainers/README.md
> @@ -49,6 +49,7 @@ The maintainer is welcome to come back at any time.
>  ## Tools for maintainers
>  
>  When a pull request is made against a package, nixpkgs CI will notify the appropriate maintainer(s) by trying to correlate the files the PR touches with the packages that need rebuilding.
> +This process is subject to error however, so we encourage PR authors to notify the appropriate people.

```suggestion
This process is subject to error, however, so if it fails, we encourage PR authors to notify the appropriate people.
```
I think the current phrasing might lead to some confusion where people always ping the authors, even when the bot already did it.
