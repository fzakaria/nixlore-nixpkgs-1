From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_spotube:_3.8.3_=E2=86=92_3.9.0_|_add_aarch64-li?= =?utf-8?q?nux_support.?=
Date: Sun, 29 Dec 2024 11:38:52 +0000
Message-ID: <368631.r2524929714@nixpkgs.nixlore.dev>
In-Reply-To: <368631@nixpkgs.nixlore.dev>
References: <368631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368631#pullrequestreview-2524929714
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`old -> new` should be used instead of `old > new` according to the [commit conventions](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#commit-conventions) for version updates.

Also, please put the maintainer list commit before the main commit.

*one way to do this: `git rebase -i HEAD~2` and swap the two commits*
