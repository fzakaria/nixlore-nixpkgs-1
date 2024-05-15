From: "soywod" <soywod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neverest: fix darwin build
Date: Wed, 15 May 2024 18:59:02 +0000
Message-ID: <311148.c2113254871@nixpkgs.nixlore.dev>
In-Reply-To: <311148@nixpkgs.nixlore.dev>
References: <311148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311148#issuecomment-2113254871
X-GitHub-Login: soywod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And found `neverest`'s failure:
>
> <https://hydra.nixos.org/build/259369057>

I got a similar error with another project of mine. I needed to add
Cocoa framework to the buildInput and manually set up NIX_LDFLAGS:

<https://github.com/soywod/himalaya/blob/7a951b48303c76e6fad18c63f9105c3c3ac94d12/flake.nix#L79-L80>
