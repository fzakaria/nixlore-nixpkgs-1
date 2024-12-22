From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rssguard: 4.5.3 -> 4.8.1
Date: Sun, 22 Dec 2024 13:24:06 +0000
Message-ID: <367224.c2558456012@nixpkgs.nixlore.dev>
In-Reply-To: <367224@nixpkgs.nixlore.dev>
References: <367224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367224#issuecomment-2558456012
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @lucasew thanks for the pointers, both taken care of!

Can you put the part you add your user to another commit?

This is kinda a trivial case so a `git reset --soft HEAD~1` can remove the commit and make stuff staged, you `git restore --staged` the package file leaving only the maintainer list code staged, commit the first, `git add -A`, commit the second, then `git push --force` because it has now a diverging commit tree.
