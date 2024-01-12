From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bruno: 1.5.1 -> 1.6.1
Date: Fri, 12 Jan 2024 22:04:24 +0000
Message-ID: <279135.c1890043666@nixpkgs.nixlore.dev>
In-Reply-To: <279135@nixpkgs.nixlore.dev>
References: <279135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279135#issuecomment-1890043666
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Anyone know why this doesn't get recognized as a Darwin rebuild? It fails to build on my `aarch64-darwin` machine anyway, but I'm more curious why it gets tagged as `rebuild-darwin: 0` in the first place.

It uses the same `meta.platforms` as the electron passed and the electron passed platforms doesn't include darwin
