From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.macholib: init at 1.16.3
Date: Sat, 28 Sep 2024 14:01:34 +0000
Message-ID: <344926.c2380650691@nixpkgs.nixlore.dev>
In-Reply-To: <344926@nixpkgs.nixlore.dev>
References: <344926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344926#issuecomment-2380650691
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are several ways, but the first way that comes to mind is `git reset --soft HEAD~1` to undo the current commit and keep the changes in the staging area, then make two new commits
