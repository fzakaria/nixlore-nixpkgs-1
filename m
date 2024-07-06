From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-task: 3.37.2 -> 3.38.0
Date: Sat, 06 Jul 2024 14:47:36 +0000
Message-ID: <323629.r2161540662@nixpkgs.nixlore.dev>
In-Reply-To: <323629@nixpkgs.nixlore.dev>
References: <323629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323629#pullrequestreview-2161540662
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Version inlining is broken (gets overridden with `(develop)`). We could backport go-task/task@9ee4f21d62382714ac829df6f9bbf1637406eb5b or just wait for the next release.
