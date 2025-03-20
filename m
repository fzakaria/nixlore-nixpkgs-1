From: "opsroller" <opsroller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: set `FD_SETSIZE` and `DARWIN_UNLIMITED_SELECT` on darwin
Date: Thu, 20 Mar 2025 23:21:09 +0000
Message-ID: <391407.c2741870292@nixpkgs.nixlore.dev>
In-Reply-To: <391407@nixpkgs.nixlore.dev>
References: <391407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391407#issuecomment-2741870292
X-GitHub-Login: opsroller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > My LSP Server is a completely different process than emacs, which is exactly why I think this patch is not up to snuff.
> 
> Yes, but watching has to (should?) happen from within Emacs - IIRC that's how LSP is designed (IDE presents sort of a virtual file system to the underlying server, the underlying server doesn't try to access files on its own).

Question, if you can only edit one file/buffer at any single moment then why would you need to watch all of the other files? Is some external process changing/generating them? It seems really like a misconfiguration on your end.

Also, I'm dying to see your LSP configuration to test it.
