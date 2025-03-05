From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tint2: fix build
Date: Wed, 05 Mar 2025 00:19:38 +0000
Message-ID: <386987.c2699330728@nixpkgs.nixlore.dev>
In-Reply-To: <386987@nixpkgs.nixlore.dev>
References: <386987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386987#issuecomment-2699330728
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very long process because of compiler changes along the way, but bisected to https://github.com/NixOS/nixpkgs/pull/377446 . Probably the build with the new build system doesn't propagate `libm` anymore.
