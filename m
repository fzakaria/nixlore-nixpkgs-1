From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.moltenvk: fix the eval on `linux`
Date: Wed, 23 Apr 2025 21:53:07 +0000
Message-ID: <400739.c2825578409@nixpkgs.nixlore.dev>
In-Reply-To: <400739@nixpkgs.nixlore.dev>
References: <400739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400739#issuecomment-2825578409
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I saw no new `darwin.*` eval failures after https://github.com/NixOS/nixpkgs/pull/400427. But today I only evaluate for `system = "x86_64-linux"`. I never seriously tried anything else (partly because `pkgsCross.*` is a good canary in the mine of so many pre-existing failures) mostly due to time constraints.
