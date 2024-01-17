From: "willjr" <willjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: facetimehd
Date: Wed, 17 Jan 2024 05:05:42 +0000
Message-ID: <280306.c1894948471@nixpkgs.nixlore.dev>
In-Reply-To: <280306@nixpkgs.nixlore.dev>
References: <280306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280306#issuecomment-1894948471
X-GitHub-Login: willjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I did a shallow dig around, and it seems like that the `media/videobuf-dma-sg.h` file it's complaining about is no longer in kernel 6.7

In fact, if I'm reading it right, it may have moved here?

- https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree/drivers/media/common/videobuf2/videobuf2-dma-sg.c?h=v6.7
