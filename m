From: "willjr" <willjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: facetimehd
Date: Mon, 22 Jan 2024 22:46:18 +0000
Message-ID: <280306.c1904962697@nixpkgs.nixlore.dev>
In-Reply-To: <280306@nixpkgs.nixlore.dev>
References: <280306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280306#issuecomment-1904962697
X-GitHub-Login: willjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for reporting this @jmc-figueira. Looks like there's a patch at [patjak/facetimehd#28](https://github.com/patjak/facetimehd/issues/28) that might fix this.

I'm not sure I can see a patch for @jmc-figueira's (and my) [build error](https://github.com/NixOS/nixpkgs/issues/280306#issue-2077038794)?

i.e. the issue you mentioned looks like it's suggesting a firmware update, rather than a missing a kernel header file during compilation?

> Unfortunately, my macbook is gathering dust somewhere, and I can only try to make time this weekend to find it and get it up to date with a fix.
> 
> In the meantime, happy to review a PR if you manage to get the patch to work.
