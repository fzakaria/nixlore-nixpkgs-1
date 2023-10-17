From: "dm0-" <dm0-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: erofs-utils 1.7 is broken
Date: Tue, 17 Oct 2023 16:22:15 +0000
Message-ID: <261394.c1766755443@nixpkgs.nixlore.dev>
In-Reply-To: <261394@nixpkgs.nixlore.dev>
References: <261394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261394#issuecomment-1766755443
X-GitHub-Login: dm0-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @hsiangkao I can wormhole the filesystem image, if that's easier. You can ping me on Matrix: @js:ukvly.org.
> 
> I don't have Matrix, yet I think a patched erofs-utils will resolve this issue, could you help confirm this?

I tested the patch on the Fedora package, and it also seems to resolve the issue there.
