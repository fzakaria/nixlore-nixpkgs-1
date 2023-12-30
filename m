From: "eryngion" <eryngion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdb: fix cross-compile with python
Date: Sat, 30 Dec 2023 00:34:44 +0000
Message-ID: <275731.c1872406496@nixpkgs.nixlore.dev>
In-Reply-To: <275731@nixpkgs.nixlore.dev>
References: <275731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275731#issuecomment-1872406496
X-GitHub-Login: eryngion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More context on `python-config` vs`pkg-config`:
https://github.com/python/cpython/pull/13500
https://github.com/python/cpython/issues/80902
https://github.com/python/cpython/issues/59795

> python itself which should be already handled by `cc-wrapper`

Yeah, except for the `-l` part. And for `pkg-config` this is only available with `python3-embed`.
