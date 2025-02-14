From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: upgrade to repository2-3
Date: Fri, 14 Feb 2025 19:12:30 +0000
Message-ID: <360151.c2660081508@nixpkgs.nixlore.dev>
In-Reply-To: <360151@nixpkgs.nixlore.dev>
References: <360151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360151#issuecomment-2660081508
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not 100% what I was going for: people should be able to build it on aarch64-linux (and the androidenv.androidPkgs attribute should work) - they just won't get the NDK or emulator. (Note that we include the NDK and emulator by default in this pre-made Android composition, when we should include them on supported platforms).
