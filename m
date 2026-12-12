From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: restore wrapper flags dropped by #596428
Date: Sat, 12 Dec 2026 12:19:39 +0000
Message-ID: <598925.r6312803484@nixpkgs.nixlore.dev>
In-Reply-To: <598925@nixpkgs.nixlore.dev>
References: <598925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598925#pullrequestreview-6312803484
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, I tested this on my linux laptop (x86_64-linux)

I got the EPIPE error on Linux before the fix and confirmed that this resolves it

Custom `commandLineArgs` also work again, both with and without `useFHSEnv`

Thanks a lot for the PR!

Reviewed-by: 4evy <4evy@users.noreply.github.com>
