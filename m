From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-branchless: fix build
Date: Mon, 09 Sep 2024 19:36:59 +0000
Message-ID: <339023.c2338929091@nixpkgs.nixlore.dev>
In-Reply-To: <339023@nixpkgs.nixlore.dev>
References: <339023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339023#issuecomment-2338929091
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Artturin Why was this merged, even though I (one of the maintainers) requested changes that have _not_ been addressed?

Sorry, my bad. I suppose I processed the top level review comment differently from a line review and did not think enough.

Here's a revert of the `fix build` commit with the formatting commit left alone https://github.com/NixOS/nixpkgs/pull/340854

Again, sorry for going over your head.
