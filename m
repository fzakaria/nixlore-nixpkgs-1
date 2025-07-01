From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/labels: label stale issues
Date: Tue, 01 Jul 2025 19:28:20 +0000
Message-ID: <419878.c3025254450@nixpkgs.nixlore.dev>
In-Reply-To: <419878@nixpkgs.nixlore.dev>
References: <419878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419878#issuecomment-3025254450
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unhandled error: HttpError: Pagination with the page parameter is not supported for large datasets, please use cursor based pagination (after/before)

This seems to appear from page 100 on. With 100 items per page, that's 10k. We never hit this with PRs, but even with issues alone, we would - we have more than 10k open issues right now.

Will revert this for now, to make the scheduled PR labeling work again.

Edit: Done in #421594.
