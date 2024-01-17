From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dpp: init at 10.0.29
Date: Wed, 17 Jan 2024 05:14:51 +0000
Message-ID: <281320.c1894955073@nixpkgs.nixlore.dev>
In-Reply-To: <281320@nixpkgs.nixlore.dev>
References: <281320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281320#issuecomment-1894955073
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think I messed up the squash now the label python got added

Do `git rebase -i HEAD~6` and remove the superfluous commits.
Also, adding the maintainer should come before adding the package.
