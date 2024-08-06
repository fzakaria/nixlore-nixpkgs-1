From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows: use more accurate skipping flag
Date: Tue, 06 Aug 2024 19:18:39 +0000
Message-ID: <331196.r2222064775@nixpkgs.nixlore.dev>
In-Reply-To: <331196@nixpkgs.nixlore.dev>
References: <331196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331196#pullrequestreview-2222064775
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tbh I don't really think we need this, because the checks aren't required to succeed for merging.

And from what I know, the `[skip treewide]` thing is really only necessary when running that workflow for a PR that touches a lot of files causes bad things to happen: https://github.com/NixOS/nixpkgs/pull/211845#issuecomment-1401220029
