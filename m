From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_16.compiler-rt: fix FreeBSD build
Date: Sat, 04 Nov 2023 21:55:53 +0000
Message-ID: <265490.c1793564201@nixpkgs.nixlore.dev>
In-Reply-To: <265490@nixpkgs.nixlore.dev>
References: <265490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265490#issuecomment-1793564201
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh nice, can we add a comment saying so? Also would be good to check that is the case with Wasm too. I can look at libc.

Comment added.  Confirmed that it's the same deal with wasm.
