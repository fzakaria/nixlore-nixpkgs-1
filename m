From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cython is missing executables
Date: Mon, 29 Apr 2024 20:26:40 +0000
Message-ID: <307596.c2083602750@nixpkgs.nixlore.dev>
In-Reply-To: <307596@nixpkgs.nixlore.dev>
References: <307596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307596#issuecomment-2083602750
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alpine doesn't install those either so should be a upstream issue https://pkgs.alpinelinux.org/contents?file=&path=&name=cython&branch=edge&repo=main&arch=x86_64, they can be installed in the derivation if that is the intention of upstream.
