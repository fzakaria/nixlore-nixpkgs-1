From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quodlibet: fix build; python.senf: init at 1.5.0
Date: Sun, 11 Aug 2024 09:53:49 +0000
Message-ID: <333086.c2282700907@nixpkgs.nixlore.dev>
In-Reply-To: <333086@nixpkgs.nixlore.dev>
References: <333086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333086#issuecomment-2282700907
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commits https://github.com/NixOS/nixpkgs/pull/326924/commits/38a8afb747cc952abc440d62bce5ac2451ef1204 and https://github.com/NixOS/nixpkgs/pull/326924/commits/211dc5b6687d765ad636a8914cf14a18d472fb59 from https://github.com/NixOS/nixpkgs/pull/326924 still have changes that are not incorporated into this PR.

So, I see two options here:

1) Merging https://github.com/NixOS/nixpkgs/pull/326924, then rebasing this PR on top of those changes.
2) Cherry-picking the first two or three commits (so, excluding the one commit with the patches) from https://github.com/NixOS/nixpkgs/pull/326924, then closing it.
