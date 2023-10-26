From: "vancluever" <vancluever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python311Packages.keyutils
Date: Thu, 26 Oct 2023 02:16:52 +0000
Message-ID: <263482.c1780309938@nixpkgs.nixlore.dev>
In-Reply-To: <263482@nixpkgs.nixlore.dev>
References: <263482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263482#issuecomment-1780309938
X-GitHub-Login: vancluever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another comment 😆  looks like [Arch re-generates the C code during the packaging process](https://gitlab.archlinux.org/archlinux/packaging/packages/python-keyutils/-/blob/a31c7afc63057709d23c3c7528f2800389280fd4/PKGBUILD#L20). I'm guessing we could do the same here.
