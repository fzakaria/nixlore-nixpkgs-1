From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ldc-bootstrap: 1.28.1, 1.30.0 -> 1.41.0, ldc: 1.40.1 -> 1.41.0
Date: Sun, 15 Jun 2025 13:56:18 +0000
Message-ID: <414928.c2973888211@nixpkgs.nixlore.dev>
In-Reply-To: <414928@nixpkgs.nixlore.dev>
References: <414928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414928#issuecomment-2973888211
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like `find ./demos/gtkD/TestWindow -type f -exec sed -i 's/debug(1)/debug(trace)/g' {} +` from https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=gtkd should fix the error for `gtkd`?

~~I would prefer to just update gtkd, which contains a fix.~~
~~This will also only leave us tilix to fix builds for.~~

EDIT: looks like gtkd will break with newer ldc.
