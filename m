From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] binutils-unwrapped-all-targets: per-target gas
Date: Sun, 04 May 2025 10:33:40 +0000
Message-ID: <394294.c2849134370@nixpkgs.nixlore.dev>
In-Reply-To: <394294@nixpkgs.nixlore.dev>
References: <394294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394294#issuecomment-2849134370
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given that binutils ld supports being multi-arch upstream, and we can't enumerate all possible triples it might be compatible with, I think it would make more sense for pwntools to fall back to trying unprefixed ld if it can't find an architecture-specific one.
