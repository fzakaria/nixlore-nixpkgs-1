From: "hugolgst" <hugolgst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goframe-gf: init at 2.9.3
Date: Wed, 30 Apr 2025 11:40:49 +0000
Message-ID: <402425.r2806768167@nixpkgs.nixlore.dev>
In-Reply-To: <402425@nixpkgs.nixlore.dev>
References: <402425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402425#pullrequestreview-2806768167
X-GitHub-Login: hugolgst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

you should run an interactive rebase to squash all the commits with `git rebase -i origin/master` into one
then you can force push to your branch `git push --force-with-lease`
