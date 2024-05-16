From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tijolo: 0.7.4 -> 0.8.1
Date: Thu, 16 May 2024 10:40:59 +0000
Message-ID: <305496.c2114862409@nixpkgs.nixlore.dev>
In-Reply-To: <305496@nixpkgs.nixlore.dev>
References: <305496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305496#issuecomment-2114862409
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do I need to squash a merge commit?

git fetch origin
git rebase origin/master
(Resolve conflicts)
git push -f mygithubremote
