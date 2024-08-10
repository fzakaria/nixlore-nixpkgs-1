From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flake.nix: add pinned devshell
Date: Sat, 10 Aug 2024 23:00:54 +0000
Message-ID: <333582.c2282306472@nixpkgs.nixlore.dev>
In-Reply-To: <333582@nixpkgs.nixlore.dev>
References: <333582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333582#issuecomment-2282306472
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This would notably be really annoying with direnv 😅
> 
> Isn't `direnv` doing something similar already?

Don't think so, though iirc nix-direnv does some file-hash-based caching, though I think that's limited to `{default,shell}.nix`
