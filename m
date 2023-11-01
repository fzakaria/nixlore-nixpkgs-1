From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] celeste-classic: init at unstable-2020-12-08
Date: Wed, 01 Nov 2023 11:17:24 +0000
Message-ID: <264717.c1788788601@nixpkgs.nixlore.dev>
In-Reply-To: <264717@nixpkgs.nixlore.dev>
References: <264717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264717#issuecomment-1788788601
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

by the way, you can put the maintainer commit in this PR as well (otherwise it's unmergeable in its current state), git is smart enough to not apply it twice (just run `git rebase -i b5f97b03a312d72bc19da535a504f25db481139e` on this branch)
