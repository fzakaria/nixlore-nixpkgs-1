From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libarchive: Remove dependency on e2fsprogs
Date: Sat, 28 Jun 2025 17:39:35 +0000
Message-ID: <420658.r2968887666@nixpkgs.nixlore.dev>
In-Reply-To: <420658@nixpkgs.nixlore.dev>
References: <420658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420658#pullrequestreview-2968887666
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I think this patch makes sense. The fact that it seems to behave differently if a dependency is not present makes me uneasy - Perhaps this should be refactored upstream, but I think this patch is fine as-is.

> And IIRC libarchive should even build correctly without that patch

I think without the patch it won't try to clear the `FS_APPEND_FL` flag, meaning the behavior will be affected.

Reviewed-by: zhaofengli <zhaofengli@users.noreply.github.com>
