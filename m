From: "jessie-ross" <jessie-ross@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] command-not-found: fix fish db does not exist error
Date: Sun, 15 Jun 2025 09:22:57 +0000
Message-ID: <408910.c2973613350@nixpkgs.nixlore.dev>
In-Reply-To: <408910@nixpkgs.nixlore.dev>
References: <408910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408910#issuecomment-2973613350
X-GitHub-Login: jessie-ross
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've seen your PR draft, but I'm a bit confused--is there something I need to change with this PR? I'm not able to see what is relevant as the draft is breaking, while this is just more of a patch that imitates the fixes used for other major shells in the meantime.

Yeah I ended up trying a deeper solution to the same issue, so https://github.com/NixOS/nixpkgs/pull/416425 would replace this PR. It disables this command by default, but when it is enabled now instead of printing a database not found message, it prints a more comprehensive message explaining how to fix it.

This is my first contribution to nix btw so I guess I will see how it goes.
