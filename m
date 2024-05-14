From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: feishu
Date: Tue, 14 May 2024 11:50:53 +0000
Message-ID: <311368.c2110004166@nixpkgs.nixlore.dev>
In-Reply-To: <311368@nixpkgs.nixlore.dev>
References: <311368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311368#issuecomment-2110004166
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like x86_64-linux is platform 10 and aarch64-linux is platform 12. If we ever decide to support this on macOS, x86_64-darwin is platform 6 and aarch64-darwin is platform 9.

Still, upon further examination the "new" links are exactly the same format as the old ones... does that mean upstream just make their old binaries unavailable? That's a bit problematic...
