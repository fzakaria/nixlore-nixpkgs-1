From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] luajit: adjust defaults LUA_(C)PATH
Date: Sat, 09 Mar 2024 18:06:04 +0000
Message-ID: <286822.c1986936216@nixpkgs.nixlore.dev>
In-Reply-To: <286822@nixpkgs.nixlore.dev>
References: <286822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286822#issuecomment-1986936216
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i can't run it on my system, both due to the network of doing a full clone of nixpkgs, and due to the memory load of nix-build.

what I usually do is running nixpkgs-review on master or unstable which is much more tractable (with staging being often broken too) and at the end I rebase. If possible I test one specific thing that could be impacted (breaking neovim piss off people so I am careful about that one).

@lolbinarycat I think you should be able to get an account on https://nix-community.org/community-builder/ to run nixpkgs-review .

If you agree with the PR , I will rebase on staging and merge towards staging. Remember it's not supposed to be perfect, but this fixes a huge mistake in how we patched the interpreters. We can patch the rest in another PR.
