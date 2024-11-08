From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.compiler_rt: Fix version tests for git
Date: Fri, 08 Nov 2024 19:23:57 +0000
Message-ID: <354471.c2465588555@nixpkgs.nixlore.dev>
In-Reply-To: <354471@nixpkgs.nixlore.dev>
References: <354471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354471#issuecomment-2465588555
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~I guess [Use --replace-fail for substitutions](https://github.com/NixOS/nixpkgs/pull/354471/commits/4ed1892f7c2670d63ee80c5370f816b0538a271f) is causing the darwin rebuilds. It could be dropped. Any opinions?~ I went ahead and dropped it in the hopes of avoiding rebuilds.
