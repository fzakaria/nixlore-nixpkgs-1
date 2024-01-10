From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tree-wide: build with openexr 3
Date: Wed, 10 Jan 2024 20:59:09 +0000
Message-ID: <279949.c1885721768@nixpkgs.nixlore.dev>
In-Reply-To: <279949@nixpkgs.nixlore.dev>
References: <279949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279949#issuecomment-1885721768
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure what the difference fundamentally ends up being but ok let's do it this way.

I suppose for each one we should check that it's still picking up openexr in case it's an optional dependency and is still just continuing to build happily without it.
