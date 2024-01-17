From: "willjr" <willjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: facetimehd
Date: Wed, 17 Jan 2024 04:59:14 +0000
Message-ID: <280306.c1894943344@nixpkgs.nixlore.dev>
In-Reply-To: <280306@nixpkgs.nixlore.dev>
References: <280306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280306#issuecomment-1894943344
X-GitHub-Login: willjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did a shallow dig around, and it seems like that the `media/videobuf-dma-sg.h` file it's complaining about is no longer in kernel 6.7
