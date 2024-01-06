From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build Agda with debug printing?
Date: Sat, 06 Jan 2024 12:14:06 +0000
Message-ID: <279147.c1879660332@nixpkgs.nixlore.dev>
In-Reply-To: <279147@nixpkgs.nixlore.dev>
References: <279147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279147#issuecomment-1879660332
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Performance is [slightly worse](https://github.com/agda/agda/pull/6863#issuecomment-1723536296), though I'd say not in a way that matters.

> Stdlib build times:
> heavy opt, debug: 6m8,176s
> heavy opt, no debug: 5m45,000s
