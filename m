From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: strip-nondeterminism: doesn't work without setting the type
Date: Mon, 17 Feb 2025 14:08:07 +0000
Message-ID: <382824.c2663239968@nixpkgs.nixlore.dev>
In-Reply-To: <382824@nixpkgs.nixlore.dev>
References: <382824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382824#issuecomment-2663239968
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds like we need to update strip-nondeterminism to get https://salsa.debian.org/reproducible-builds/strip-nondeterminism/-/commit/f1017c675abea533bd60272f1bedfbccf759b9c9
