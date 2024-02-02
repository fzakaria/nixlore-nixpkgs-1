From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lzip: add mingw support
Date: Fri, 02 Feb 2024 21:47:28 +0000
Message-ID: <285875.r1860441082@nixpkgs.nixlore.dev>
In-Reply-To: <285875@nixpkgs.nixlore.dev>
References: <285875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285875#pullrequestreview-1860441082
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. There is currently [a patch on the mailing list](https://lists.nongnu.org/archive/html/lzip-bug/2023-08/msg00005.html), which is stale and is not trivial anyway, because the patch there has to be unconditional, i.e. extension must be detected automatically.

Still, a possible improvement could be to apply `substituteAll` on the patch with `stdenv.hostPlatform.extensions.executable`. I'll leave it to the other reviewers to decide if they wish.

Reviewed-by: wegank <wegank@users.noreply.github.com>
