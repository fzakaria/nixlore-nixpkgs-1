From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_nixos/dokuwiki:_don=E2=80=99t_use_`lib.escapeSh?= =?utf-8?q?ellArg`?=
Date: Sat, 07 Sep 2024 13:49:55 +0000
Message-ID: <340309.r2287500134@nixpkgs.nixlore.dev>
In-Reply-To: <340309@nixpkgs.nixlore.dev>
References: <340309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340309#pullrequestreview-2287500134
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks correct to me. I suggest factoring out an `escapePHPString` function.
