From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxpaint: add mainProgram and use finalAttrs
Date: Thu, 26 Sep 2024 20:14:14 +0000
Message-ID: <343734.c2377849780@nixpkgs.nixlore.dev>
In-Reply-To: <343734@nixpkgs.nixlore.dev>
References: <343734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343734#issuecomment-2377849780
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also share the same point of view, but this is how it's usually done in the project. I got my own PRs rejected because of exactly the same thing.

If you quickly want to split the commits, here's how I would do to avoid messing with git:

1. Remove `meta.mainProgram` from the nix file, then `commit --amend`
2. Put it back, create a new commit: `tuxpaint: add meta.mainProgram`
