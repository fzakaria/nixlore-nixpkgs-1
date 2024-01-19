From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Mailman updates
Date: Fri, 19 Jan 2024 22:58:22 +0000
Message-ID: <281823.c1901261654@nixpkgs.nixlore.dev>
In-Reply-To: <281823@nixpkgs.nixlore.dev>
References: <281823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281823#issuecomment-1901261654
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais its ok on my system `nix-build -A python3Packages.mocket --check --argstr system aarch64-linux` fails on master, probably because of binfmt, and log is very different to error on ofborg

whats strange is that now `nixosTests.mailman` fails on x86_64-linux :shrug:  ( builds locally for me )
