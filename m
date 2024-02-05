From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libpng
Date: Mon, 05 Feb 2024 22:57:06 +0000
Message-ID: <278130.c1928454682@nixpkgs.nixlore.dev>
In-Reply-To: <278130@nixpkgs.nixlore.dev>
References: <278130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278130#issuecomment-1928454682
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `tar.gz` workaround works for me (as does the intermediary file workaround). Considering that this looks like it can blow up randomly on any other packages that use `tar.xz` in the future, I'd suggest we try to investigate and fix it. I have one `nixpkgs` setup here where it reproducibly fails, so I could help testing.
