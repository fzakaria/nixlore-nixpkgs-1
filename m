From: "bnlrnz" <bnlrnz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] wlr-layout-ui: 1.6.11 -> 1.6.14
Date: Fri, 28 Jun 2024 15:45:51 +0000
Message-ID: <323157.c2197210215@nixpkgs.nixlore.dev>
In-Reply-To: <323157@nixpkgs.nixlore.dev>
References: <323157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323157#issuecomment-2197210215
X-GitHub-Login: bnlrnz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failing of "Check cherry-picks / check (pull_request_target)" is caused by different baseline versions of the package between 24.05 and 24.11. This should not be an issue.
