From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.furo: 2024.5.6 -> 2024.8.6
Date: Wed, 02 Oct 2024 12:23:59 +0000
Message-ID: <345878.c2388512821@nixpkgs.nixlore.dev>
In-Reply-To: <345878@nixpkgs.nixlore.dev>
References: <345878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345878#issuecomment-2388512821
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the other PR is marked as a draft and I don't know how long it will take to be ready for merging, I'd say, we can probably get this PR merged sooner.
But before that, the branch needs to be changed from master to staging, since this update causes too many rebuilds for the master branch. See [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/42233e3e0c126f2b27aac228c9dc994d31b4d55d/CONTRIBUTING.md#rebasing-between-branches-ie-from-master-to-staging) for how to change it properly.
