From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbgate: 5.2.8 -> 5.3.0
Date: Mon, 10 Jun 2024 10:58:14 +0000
Message-ID: <318546.c2158030946@nixpkgs.nixlore.dev>
In-Reply-To: <318546@nixpkgs.nixlore.dev>
References: <318546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318546#issuecomment-2158030946
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't have write access to fix conflicting files

Yeah, I cannot merge it with this and resolving the merge conflicts via the web ui will create an ugly merge commit which we try to avoid.

In your local clone, add the nixos/nixpkgs repo as a remote (eg named upstream) and then rebase your branch on the upstream/master branch. While doing that, git will stop and prompt you to fix the merge conflict. After that is done, just git add the file and git rebase --continue. To not accidentally ping many people if something goes wrong, draft the PR before.
