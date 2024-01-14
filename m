From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyopengl: fix substituteInPlace
Date: Sun, 14 Jan 2024 22:56:14 +0000
Message-ID: <281017.c1891100860@nixpkgs.nixlore.dev>
In-Reply-To: <281017@nixpkgs.nixlore.dev>
References: <281017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281017#issuecomment-1891100860
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Pyopengl is broken on `platform/glx`, which is what x86_64-linux seems to default to. The substitutions were broken in [7266286](https://github.com/NixOS/nixpkgs/commit/726628629f7ef3bf9b392e9f89b5a60b22f9836f) during `python-updates`. This would've been caught with #260776. _(please review it xoxo)_

i wonder if a few of the tests under `tests` can be enabled.
