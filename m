From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hdbscan: Fix build
Date: Fri, 01 Dec 2023 07:41:33 +0000
Message-ID: <269435.c1835622435@nixpkgs.nixlore.dev>
In-Reply-To: <269435@nixpkgs.nixlore.dev>
References: <269435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269435#issuecomment-1835622435
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build python311Packages.hdbscan

the commit message needs to be changed, as noted above, to `python311Packages.hdbscan: fix build` this will allow the CI to fire off builds to test your change.   change the name by amending the last commit message: `git commit --amend` then push the changes `git push --force-with-lease`.  this is mentioned in https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-tos
