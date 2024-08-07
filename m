From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests: pass thru pkgs when available
Date: Wed, 07 Aug 2024 03:41:10 +0000
Message-ID: <331873.r2222562548@nixpkgs.nixlore.dev>
In-Reply-To: <331873@nixpkgs.nixlore.dev>
References: <331873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331873#pullrequestreview-2222562548
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a minor suggestion, but this looks good to me, though I don't fully understand this fully

> This allows for being able to test cross compilation, musl, LLVM, static nixpkgs, etc.

Could you give an example of what's now possible with this? And couldn't one set `nixpkgs.pkgs` to also achieve this?

Oh and ping @roberth
