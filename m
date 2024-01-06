From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-23.11] wamr: 1.2.3 -> 1.3.0
Date: Sat, 06 Jan 2024 19:41:46 +0000
Message-ID: <274072.c1879799060@nixpkgs.nixlore.dev>
In-Reply-To: <274072@nixpkgs.nixlore.dev>
References: <274072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274072#issuecomment-1879799060
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should perhaps revisit this backport given CVE-2023-52284.

If there are compatibility problems with backporting the bump, the patch, https://github.com/bytecodealliance/wasm-micro-runtime/commit/6382162711a9cfaedc63de9065b0bc6eda8123f3 does apply (after some hacking due to `sourceRoot`-relativeness) and build. Though it would be nice to have some tests on this package if we were going to go down that route.
