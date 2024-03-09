From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add patchAntBuildfilesHook and use (almost) treewide
Date: Sat, 09 Mar 2024 15:28:09 +0000
Message-ID: <294516.c1986885899@nixpkgs.nixlore.dev>
In-Reply-To: <294516@nixpkgs.nixlore.dev>
References: <294516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294516#issuecomment-1986885899
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I use substituteInPlace for the job, however we could use an xml manipulation program aswell.

It feels safer to use XML tooling, but as long as substituteInPlace fails if it doesn't perform any modification, that's probably good enough? (We should design for preventing silent regressions.)
