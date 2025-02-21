From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.lida: init at 0.0.14
Date: Fri, 21 Feb 2025 00:44:09 +0000
Message-ID: <383724.c2673063198@nixpkgs.nixlore.dev>
In-Reply-To: <383724@nixpkgs.nixlore.dev>
References: <383724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383724#issuecomment-2673063198
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just fyi, your matplotlib commits are in this PR too. You can drop them with `git rebase -i`.

This is intentional, because without this commit, the package cannot be built. Therefore, this pr must be merged after #383710 for manual or automatic git fast-forward.
