From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_47_=E2=86=92_48?=
Date: Tue, 29 Apr 2025 13:46:09 +0000
Message-ID: <386514.c2838990200@nixpkgs.nixlore.dev>
In-Reply-To: <386514@nixpkgs.nixlore.dev>
References: <386514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386514#issuecomment-2838990200
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a way to merge commits on flake inputs?

You can use `"github:NixOS/nixpkgs?ref=pull/386514/head"` (or `?ref=pull/386514/merge`) as a flake input, if that's what you're asking.

_EDIT: for clarity `refs/pull/<number>/[merge|head]` is a [GitHub feature](https://stackoverflow.com/questions/63594658/git-refs-merge-vs-head-in-pull-request), not a flake feature. Using `?ref=` to refer to a specific `refs/` is a flake feature, though._
