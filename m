From: "kxxt" <kxxt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracexec: Packaging improvements
Date: Sat, 18 May 2024 16:38:24 +0000
Message-ID: <310158.c2118875621@nixpkgs.nixlore.dev>
In-Reply-To: <310158@nixpkgs.nixlore.dev>
References: <310158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310158#issuecomment-2118875621
X-GitHub-Login: kxxt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @kxxt
> 
> How does this work in the [AUR package](https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=tracexec) (which only has `0.1.0` but that already has the relevant code [kxxt/tracexec@b8d29bd](https://github.com/kxxt/tracexec/commit/b8d29bdc8c6d8c00dfd0d937ae73b54c6f81595b))? Is the compiler just always called/aliased `aarch64-linux-gnu-gcc` there?

Because when host and target architecture is the same, a compatible symlink is there, at least on Arch Linux(and Ubuntu or GitHub runner image) . (e.g. aarch64-linux-gnu-gcc symlinked to gcc).
