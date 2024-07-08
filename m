From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nodejs: fix sandboxed build on darwin
Date: Mon, 08 Jul 2024 09:42:09 +0000
Message-ID: <262124.c2213539405@nixpkgs.nixlore.dev>
In-Reply-To: <262124@nixpkgs.nixlore.dev>
References: <262124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262124#issuecomment-2213539405
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased, ofborg is happy now except for LLVM build timeouts on Darwin, but it builds for me on aarch64-darwin (sandbox enabled), aarch64-linux and x86_64-linux. I don’t have x86_64-darwin to test though.
