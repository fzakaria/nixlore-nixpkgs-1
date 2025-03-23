From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alterware-launcher: init at 0.11.2
Date: Sun, 23 Mar 2025 19:31:58 +0000
Message-ID: <392449.c2746381389@nixpkgs.nixlore.dev>
In-Reply-To: <392449@nixpkgs.nixlore.dev>
References: <392449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392449#issuecomment-2746381389
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you move the commit adding you as a maintainer before the other commit because it depends on you being a maintainer. You just need to run `git rebase -i HEAD~2` and swap the two commits.
