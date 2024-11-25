From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_treewide:_don=E2=80=99t_set_`ulimit_-n`_in_buil?= =?utf-8?q?ds?=
Date: Mon, 25 Nov 2024 23:08:08 +0000
Message-ID: <351783.c2499216986@nixpkgs.nixlore.dev>
In-Reply-To: <351783@nixpkgs.nixlore.dev>
References: <351783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351783#issuecomment-2499216986
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fixed the Darwin `glibc` cross patch probably. Embarrassing mistake. Someone should verify the build.

missed that in reviewing it too. diffs of diffs are the worst. and it also seems like the formatter switches rules on where to put the `''` and indention based on if there is a `+` or not, which is cluttering the diffs too.

edit: tho `hide whitespace` takes care of formatter sins.
