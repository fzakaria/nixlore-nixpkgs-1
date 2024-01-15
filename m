From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frei0r: 1.8.0 -> 2.3.1
Date: Mon, 15 Jan 2024 21:15:57 +0000
Message-ID: <277934.c1892772301@nixpkgs.nixlore.dev>
In-Reply-To: <277934@nixpkgs.nixlore.dev>
References: <277934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277934#issuecomment-1892772301
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `obs-studio-plugins.obs-replay-source` seems to build without this commit

It didn't when I made this PR two weeks ago.  I just tried it and the build fails with the `uthash` error on that `master` revision.

Anyway, I've rebased and now `obs-studio-plugins.obs-replay-source` builds fine on this branch too.
