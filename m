From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-rebuild-ng: enable by default
Date: Wed, 11 Jun 2025 08:58:42 +0000
Message-ID: <415640.c2961803574@nixpkgs.nixlore.dev>
In-Reply-To: <415640@nixpkgs.nixlore.dev>
References: <415640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415640#issuecomment-2961803574
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > CI failures seems to be from some issue in `master` since lots of actions are failing.
> 
> Can you try to rebase and force-push? It shouldn't really be failing.

Rebased, but yes, it seems to be a regression in `master`: https://github.com/NixOS/nixpkgs/pull/415719.
