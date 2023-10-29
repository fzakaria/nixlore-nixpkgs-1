From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: rewrite stateVersion docs (again), clean up some stateVersion usages (again)
Date: Sun, 29 Oct 2023 11:48:50 +0000
Message-ID: <263744.c1784080552@nixpkgs.nixlore.dev>
In-Reply-To: <263744@nixpkgs.nixlore.dev>
References: <263744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263744#issuecomment-1784080552
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This option lets NixOS know which release established the stateful data on the system

This sentence is good. It's the most intuitive single-line answer to "what does this option do" I've seen yet.

I still think we should keep the punchy later lines, but the first paragragh could be changed to:
```
# This option lets NixOS know which release established the stateful data on the system
# so that release upgrades do not break compatibility with existing state.
```
