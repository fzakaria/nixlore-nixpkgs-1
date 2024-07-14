From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.yarg: remove nose and modernize
Date: Sun, 14 Jul 2024 21:22:39 +0000
Message-ID: <327170.r2176717187@nixpkgs.nixlore.dev>
In-Reply-To: <327170@nixpkgs.nixlore.dev>
References: <327170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327170#pullrequestreview-2176717187
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good, thank you for sending this upstream! Sorry that I can’t merge these myself…

By the way, I only just recently learned about `fetchpatch2` and https://github.com/NixOS/nixpkgs/issues/257446 – if you’re a best‐practices stickler like me then you might be interested in starting to use `fetchpatch2 { url = "…?full_index=1"; }` for GitHub patches. (But this is absolutely not worth holding up this PR over, given how ubiquitous `fetchpatch` is already.)

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
