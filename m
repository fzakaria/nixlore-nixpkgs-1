From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deno: 2.2.1 -> 2.2.2
Date: Tue, 25 Feb 2025 10:59:50 +0000
Message-ID: <384982.c2681577047@nixpkgs.nixlore.dev>
In-Reply-To: <384982@nixpkgs.nixlore.dev>
References: <384982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384982#issuecomment-2681577047
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofalvai  I've pulled in your change since it should help with build times on aarch64-darwin. I did adjust it to only add lld for darwin. I've not added a restriction on aarch64 but that'd be another improvement.

Or as discussed we could try use lld on all platforms?
