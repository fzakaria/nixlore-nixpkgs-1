From: "willjr" <willjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: facetimehd
Date: Wed, 17 Jan 2024 22:27:48 +0000
Message-ID: <280306.c1897152395@nixpkgs.nixlore.dev>
In-Reply-To: <280306@nixpkgs.nixlore.dev>
References: <280306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280306#issuecomment-1897152395
X-GitHub-Login: willjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this mean that the issue is upstream (specifically, the driver code hasn't updated the include accordingly)?

Well, upstream hasn't had a commit in ~3yr?
- https://github.com/patjak/facetimehd

It's also worth noting that on my (old) MBP, the camera seems to work fine without the facetimehd driver — YMMV, and I'm not 100% certain whether the quality is worse with the built-in driver.

It even seems like [the Linux Hardware DB](https://linux-hardware.org/?id=usb:05ac-8510) shows it may be directly supported by the kernel these days, too?
