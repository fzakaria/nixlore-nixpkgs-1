From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Add myself as maintainer to a bunch of packages
Date: Fri, 03 Jan 2025 10:59:04 +0000
Message-ID: <370535.c2569046384@nixpkgs.nixlore.dev>
In-Reply-To: <370535@nixpkgs.nixlore.dev>
References: <370535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370535#issuecomment-2569046384
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> do you think it is a good idea to format files in a PR where I add myself as a maintainer? Because I don't think that's a good idea...
If you want me to do this, I'll do it, but in seperate patches!

I think a few files were formatted already and your addition broke the formatter (it's not as diff-preserving as claimed in the RFC after all). The list of affected files should be in the output of the failed GHA job. Leave the others as-is ideally, no need to generate large diffs for such small change diff-wise.
