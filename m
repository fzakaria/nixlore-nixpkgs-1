From: "luftmensch-luftmensch" <luftmensch-luftmensch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmsu: migrate to buildGoModule
Date: Tue, 11 Jun 2024 06:29:16 +0000
Message-ID: <318316.c2159898514@nixpkgs.nixlore.dev>
In-Reply-To: <318316@nixpkgs.nixlore.dev>
References: <318316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318316#issuecomment-2159898514
X-GitHub-Login: luftmensch-luftmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > You should probaly make the move to `pkgs/by-name` as a separate commit
> > 
> > 
> > I've always done like that. There is some motivation for doing so?
> 
> The reason is that the way it is currently done, git won't recognize the rename and will handle package.nix as a new file. Following, history for that isn't connected to the history of the old file anymore. You can check this here: https://github.com/NixOS/nixpkgs/commits/f23f296e040706920d05aa1b7eb342014feb2cd7/pkgs/by-name/tm/tmsu/package.nix
> 
> If the rename is recognized, github will show the file rename as part of the history and will link to the history of the file before the rename.

Should I ditch the current worktree and make two different commits in order to handle this flow?

EDIT: Thanks @Mic92!
