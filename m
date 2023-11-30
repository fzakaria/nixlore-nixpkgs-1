From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sysctl: Move changelog entry for yama
Date: Thu, 30 Nov 2023 17:45:38 +0000
Message-ID: <271171.c1834265189@nixpkgs.nixlore.dev>
In-Reply-To: <271171@nixpkgs.nixlore.dev>
References: <271171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271171#issuecomment-1834265189
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I don't think it makes sense to backport this at this point in time.
> 
> Then I think a new PR must be made for release-23.11 to remove the entry there.

This entry is not there: https://github.com/NixOS/nixpkgs/blob/release-23.11/nixos/doc/manual/release-notes/rl-2311.section.md

The exact reason we are moving the release entry is because this was merged after the cut-off.
