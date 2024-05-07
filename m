From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minecraft: mark broken
Date: Tue, 07 May 2024 17:43:36 +0000
Message-ID: <299645.c2098980516@nixpkgs.nixlore.dev>
In-Reply-To: <299645@nixpkgs.nixlore.dev>
References: <299645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299645#issuecomment-2098980516
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I have a bottom line question (haven't read all prior discussions): Is the derivation actually usable? For anyone?
> 
> no, it is broken.

It actually *is* usable, so long as you don't try to play relatively recent minecraft versions with it. Older versions still work because they don't bundle natively compiled code.

This is why I was hesitant to mark it broken in the first place. But other than that, broken + comment is probably fine for now, and we should invent a better solution for these things.
