From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cffi: fix tests on FreeBSD
Date: Sun, 17 Nov 2024 22:45:52 +0000
Message-ID: <329076.c2481646604@nixpkgs.nixlore.dev>
In-Reply-To: <329076@nixpkgs.nixlore.dev>
References: <329076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329076#issuecomment-2481646604
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`darwin-use-libffi-closures.diff` is a workaround for the old SDK on x86_64-darwin. It can be dropped for 25.05 since the default will be newer than 10.15.

`clang-pointer-substraction-warning.diff` can probably be dropped. Upstream addressed the issue in https://github.com/python-cffi/cffi/pull/78.
