From: "jackyliu16" <jackyliu16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_mongocxx:_3.8.2_=E2=86=92_3.10.2?=
Date: Wed, 03 Jul 2024 16:37:50 +0000
Message-ID: <324374.c2206767219@nixpkgs.nixlore.dev>
In-Reply-To: <324374@nixpkgs.nixlore.dev>
References: <324374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324374#issuecomment-2206767219
X-GitHub-Login: jackyliu16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, you should spilt the action of add maintainer and update package in two commit. It was my mistake.

> When adding yourself as maintainer in the same pull request, make a separate commit with the message maintainers: add <handle>. Add the commit before those making changes to the package or module. See [Nixpkgs Maintainers](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) for details.

So for your situation you should change the commit message of [maintainers: add \<handle\>](https://github.com/NixOS/nixpkgs/pull/324374/commits/b173f1a3841e1f8c214441c768fb371e4ce165f9) into `maintainers: add vcele` and squash [mongocxx: adding myself to maintainers](https://github.com/NixOS/nixpkgs/pull/324374/commits/70863ab9b1321a6e71d0f404f8bb86644a8d810d) into [mongocxx: 3.8.1 -> 3.10.2](https://github.com/NixOS/nixpkgs/pull/324374/commits/e8bc8e6b371b31f62d6ac942ad9e95f379312b93)
