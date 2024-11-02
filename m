From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: dosbox-staging-0.81.1 (aarch64-darwin)
Date: Sat, 02 Nov 2024 16:19:48 +0000
Message-ID: <319617.c2453037703@nixpkgs.nixlore.dev>
In-Reply-To: <319617@nixpkgs.nixlore.dev>
References: <319617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319617#issuecomment-2453037703
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see this is no longer relevant on `aarch64-darwin`, but noticed that `x86_64-darwin` still fails to build, so I made a fix: https://github.com/NixOS/nixpkgs/pull/353160
