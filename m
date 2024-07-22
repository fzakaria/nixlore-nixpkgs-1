From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Enforce nixfmt on new files and changed files that were already formatted
Date: Mon, 22 Jul 2024 16:44:08 +0000
Message-ID: <326407.c2243389119@nixpkgs.nixlore.dev>
In-Reply-To: <326407@nixpkgs.nixlore.dev>
References: <326407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326407#issuecomment-2243389119
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think https://github.com/NixOS/nixfmt/issues/179 may block this and https://github.com/NixOS/nixpkgs/pull/322537, because the `/* lang */` tagging pattern is [apparently](https://github.com/NixOS/nixfmt/issues/179#issuecomment-2031258187) used a lot in the test suite.

e.g:

https://github.com/NixOS/nixpkgs/blob/0bf815b4fc91e03d7247e9a21740678b1fac961d/nixos/tests/switch-test.nix#L8-L10
