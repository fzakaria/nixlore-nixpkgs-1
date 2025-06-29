From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .git-blame-ignore-revs: add formatting change for READMEs
Date: Sun, 29 Jun 2025 20:00:45 +0000
Message-ID: <421095.c3017036813@nixpkgs.nixlore.dev>
In-Reply-To: <421095@nixpkgs.nixlore.dev>
References: <421095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421095#issuecomment-3017036813
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/actions/runs/15958754116/job/45008434400#step:7:1

> `fatal: couldn't find remote ref contrib-blame-ignore`

Does this happen when the PR branch is already deleted? Should we be using the commit sha instead of the branch ref?
