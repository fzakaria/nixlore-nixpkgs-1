From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm: 10.12.3 -> 10.12.4
Date: Fri, 27 Jun 2025 09:05:57 +0000
Message-ID: <420432.r2965558849@nixpkgs.nixlore.dev>
In-Reply-To: <420432@nixpkgs.nixlore.dev>
References: <420432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420432#pullrequestreview-2965558849
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good!

`openlist` package tests are flaky, unrelated to this PR (with `--rebuild` on master I got it to fail, and currently it builds on this PR)

Reviewed-by: gepbird <gepbird@users.noreply.github.com>
