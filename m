From: "Daholli" <Daholli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: add max06
Date: Sun, 01 Jun 2025 21:08:23 +0000
Message-ID: <413015.c2927908566@nixpkgs.nixlore.dev>
In-Reply-To: <413015@nixpkgs.nixlore.dev>
References: <413015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413015#issuecomment-2927908566
X-GitHub-Login: Daholli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I see your point this only really works for single commit PRs, once a PR has multiple commits from multiple people a squash is no longer possible. E.g usually you would have added yourself to the maintainer list as a separate commit, but still within your PR for adding yourself to the vivaldi maintainers. 

This would no longer make squash a viable option since those two commits are meant to be separate.
(allowing multiple merge options is also more error prone, since people could accidentally hit the wrong button when they were not meant to)
