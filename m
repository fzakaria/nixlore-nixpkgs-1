From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/manual-nixpkgs: build nixpkgs on staging and stable branches
Date: Fri, 30 May 2025 21:41:18 +0000
Message-ID: <412102.c2923570420@nixpkgs.nixlore.dev>
In-Reply-To: <412102@nixpkgs.nixlore.dev>
References: <412102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412102#issuecomment-2923570420
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But afaict, the nixos manual doesn't have a nixpkgs top-level attribute, so won't show as a rebuild (?).

Yeah. There's a `pkgs.nixpkgs-manual` but I can't find a corresponding `pkgs.nixos-manual`. There's also _surprisingly_ few references to "nixos/doc" in-tree...

I wonder if that's for any particular reason or just that it's never needed to be in the main nixpkgs set?

If there's no reason _not_ to include it in `pkgs`, that may be a simple solution to that problem. Assuming all the other assumptions hold true! :sweat_smile:
