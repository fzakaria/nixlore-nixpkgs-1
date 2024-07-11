From: "ejiektpobehuk" <ejiektpobehuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: qutebrowser
Date: Thu, 11 Jul 2024 09:53:35 +0000
Message-ID: <326248.c2222511006@nixpkgs.nixlore.dev>
In-Reply-To: <326248@nixpkgs.nixlore.dev>
References: <326248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326248#issuecomment-2222511006
X-GitHub-Login: ejiektpobehuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a https://github.com/NixOS/nixpkgs/pull/325773 PR fixing it by pinning to Python 3.11, the latest version with `distutils` which were removed in 3.12.

`distutils` documentations [suggests](https://docs.python.org/3.11/library/distutils.html#module-distutils) moving to `setuptools`.
Archlinux package [does exactly that](https://gitlab.archlinux.org/archlinux/packaging/packages/qutebrowser/-/blob/0a3c6e82a1f89f3ec38887f63108c820cc088e6b/PKGBUILD#L14).
