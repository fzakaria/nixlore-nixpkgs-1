From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_iprover:_3.1_=E2=86=92_3.8.1?=
Date: Mon, 08 Jan 2024 17:47:36 +0000
Message-ID: <278457.c1881555613@nixpkgs.nixlore.dev>
In-Reply-To: <278457@nixpkgs.nixlore.dev>
References: <278457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278457#issuecomment-1881555613
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nominally, it looks like an issue with replacement of basename-only dynamic library names (if any) with full-path references. However, I can't even grep for the reported error location in Nixpkgs…

And I don't use Darwin neither.

It was Linux-only before, maybe let's return to it until any macOS users get interested in debugging?
