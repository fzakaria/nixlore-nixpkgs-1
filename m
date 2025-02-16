From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.langchain-core: 0.3.31 -> 0.3.35
Date: Sun, 16 Feb 2025 00:47:29 +0000
Message-ID: <382206.c2661169111@nixpkgs.nixlore.dev>
In-Reply-To: <382206@nixpkgs.nixlore.dev>
References: <382206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382206#issuecomment-2661169111
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In nixpkgs-review,
1. I'm seeing a test failure in `test_unknown_server` for Python3Packages.httplib2 @ 0.22.0. This breaks 9 packages.
2. Python313Packages.langgraph-checkpoint-duckdb @2.0.2 has a test failure but I suspect it's affecting only a few packages. (There is no subsequent update.)
