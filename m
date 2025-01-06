From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.runstats: init at 2.0.0
Date: Mon, 06 Jan 2025 13:39:15 +0000
Message-ID: <371277.c2573132049@nixpkgs.nixlore.dev>
In-Reply-To: <371277@nixpkgs.nixlore.dev>
References: <371277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371277#issuecomment-2573132049
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was having a pytest error and i fixed it with the last commit. I dont know how to split commits but now i will look into that.

Search for `git rebase --interactive` to join, to split you can `git reset --soft` that will drop the commits but stage the changes then you redo the commits.

At the end you `git push --force` to update the commits here.
