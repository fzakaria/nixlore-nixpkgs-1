From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nuv: init at 3.0.1-beta.2405292059
Date: Sun, 16 Jun 2024 12:53:34 +0000
Message-ID: <316731.c2171576824@nixpkgs.nixlore.dev>
In-Reply-To: <316731@nixpkgs.nixlore.dev>
References: <316731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316731#issuecomment-2171576824
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you do `git rebase -i 5d09f92c53c8bbc5fc14c8d673b233c217ea05a9` (the hash of the commit above the first `nuv: init at 3.0.1-beta.2405292059`) and then mark all commits except the top one as `f` or `fixup`? That should do it.

In the meanwhile, I'll temporarily mark the PR as draft in case something goes wrong, so we avoid mass pinging people.
