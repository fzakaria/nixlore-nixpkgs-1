From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: fix withCFlags
Date: Sat, 12 Apr 2025 01:01:20 +0000
Message-ID: <393458.c2798348361@nixpkgs.nixlore.dev>
In-Reply-To: <393458@nixpkgs.nixlore.dev>
References: <393458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393458#issuecomment-2798348361
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I suspect that it should not really be an environment variable, but people think it is, because of its capitalized spelling.

I thought `NIX_CFLAGS_COMPILE` were an environment variable taken by the patched/wrapped CC. Is it?
