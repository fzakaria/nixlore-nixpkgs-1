From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: dockerTools - unable to create image for pkgs.pkgsCross.musl64.hello
Date: Sat, 18 Nov 2023 00:07:06 +0000
Message-ID: <266840.c1817272648@nixpkgs.nixlore.dev>
In-Reply-To: <266840@nixpkgs.nixlore.dev>
References: <266840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266840#issuecomment-1817272648
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cant see a reason why it would not be readable

https://github.com/bminor/musl/blob/f314e133929b6379eccc632bef32eaebb66a7335/Makefile#L161-L163

https://github.com/bminor/musl/blob/f314e133929b6379eccc632bef32eaebb66a7335/Makefile#L194-L195

https://github.com/bminor/musl/blob/f314e133929b6379eccc632bef32eaebb66a7335/Makefile#L212-L213
