From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Various VSCode / VSCodium extension themes
Date: Fri, 19 Jan 2024 20:51:04 +0000
Message-ID: <280941.c1901096768@nixpkgs.nixlore.dev>
In-Reply-To: <280941@nixpkgs.nixlore.dev>
References: <280941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280941#issuecomment-1901096768
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Would you mind moving the maintainership changes to each respective commit? Right now, they are all bundled
> 
> What if I close this PR and I open a new one? It should be easier for me instead of removing all commits and recreating all of them.

`git reset --soft` to the initial commit then `git add --interactive` to stage hunks in the file for each commit.
