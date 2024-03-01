From: "kurnevsky" <kurnevsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: epkgs.treesit-grammars can't find native libraries anymore
Date: Fri, 01 Mar 2024 20:05:45 +0000
Message-ID: <292496.c1973836634@nixpkgs.nixlore.dev>
In-Reply-To: <292496@nixpkgs.nixlore.dev>
References: <292496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292496#issuecomment-1973836634
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before the update emacs successfully found this lib:
```
openat(AT_FDCWD, "/nix/store/ggxdmj3c02bx6b3pnv9ngcl1xg52k2dm-emacs-packages-deps/lib/libtree-sitter-rust.so", O_RDONLY|O_CLOEXEC) = 12
```

But it was looking for it only after rust-ts-mode was activated. Now it looks at startup, hm...
