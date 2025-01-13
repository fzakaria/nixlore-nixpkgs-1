From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ruffle: nightly-2024-11-07 -> nightly-2025-01-04
Date: Mon, 13 Jan 2025 17:23:52 +0000
Message-ID: <371012.c2587730536@nixpkgs.nixlore.dev>
In-Reply-To: <371012@nixpkgs.nixlore.dev>
References: <371012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371012#issuecomment-2587730536
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another force push to rewrite `meta` section to remove the use of `with` keyword which can cause inconsistencies when used within a build attrset.[1] I also just generally dislike `with` when used in attrsets since the behavior isn't obvious. 

- [1] https://discourse.nixos.org/t/why-are-there-so-many-ways-to-reference-lib-and-do-they-matter/2920/8
