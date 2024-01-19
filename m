From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Various VSCode / VSCodium extension themes
Date: Fri, 19 Jan 2024 20:45:12 +0000
Message-ID: <280941.c1901090432@nixpkgs.nixlore.dev>
In-Reply-To: <280941@nixpkgs.nixlore.dev>
References: <280941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280941#issuecomment-1901090432
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Would you mind moving the maintainership changes to each respective commit? Right now, they are all bundled
> 
> What if I close this PR and I open a new one? It should be easier for me instead of removing all commits and recreating all of them.

There's no need to create a new PR, just do `git rebase -i 1b4f26bc4e0af3c5b4475cca8f0ff67a14bcc1ac^ --mixed`, redo your commits properly, and then once its done, just do `git push -f patch-8`
