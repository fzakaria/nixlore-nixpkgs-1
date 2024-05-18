From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracexec: Packaging improvements
Date: Sat, 18 May 2024 15:41:51 +0000
Message-ID: <310158.c2118861598@nixpkgs.nixlore.dev>
In-Reply-To: <310158@nixpkgs.nixlore.dev>
References: <310158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310158#issuecomment-2118861598
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kxxt

How does this work in the [AUR package](https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=tracexec) (which only has `0.1.0` but that already has the relevant code https://github.com/kxxt/tracexec/commit/b8d29bdc8c6d8c00dfd0d937ae73b54c6f81595b)? Is the compiler just always called/aliased `aarch64-linux-gnu-gcc` there?
