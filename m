From: "rohanssrao" <rohanssrao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lumafly: use dotnet sdk 9 as sdk 7 has been marked insecure
Date: Thu, 05 Dec 2024 03:02:19 +0000
Message-ID: <360640.c2518985631@nixpkgs.nixlore.dev>
In-Reply-To: <360640@nixpkgs.nixlore.dev>
References: <360640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360640#issuecomment-2518985631
X-GitHub-Login: rohanssrao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gepbird I made the edits, thanks!
I'm not sure how to squash my commits.
```sh
$ git clone -b --depth=1 git@github.com:rohanssrao/nixpkgs.git && cd nixpkgs
$ git rebase -i HEAD~3
fatal: invalid upstream 'HEAD~3'
$ git log
commit f37ceed67a971f506fac3dbc3c3f100d979f36be (grafted, HEAD -> patch-1, origin/patch-1)
Author: rohanssrao <rohanssrao@gmail.com>
Date:   Wed Dec 4 21:18:07 2024 -0500

    Merge branch 'NixOS:master' into patch-1
```
It seems like I can only see the last commit.
