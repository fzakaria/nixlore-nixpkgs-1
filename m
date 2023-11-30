From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs: set 29 as default version and remove 28
Date: Thu, 30 Nov 2023 15:25:59 +0000
Message-ID: <270558.c1833996738@nixpkgs.nixlore.dev>
In-Reply-To: <270558@nixpkgs.nixlore.dev>
References: <270558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270558#issuecomment-1833996738
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > We could technically probably go as low as 26 or 27 without any trouble whatsoever but that'd be a bit extreme.
> 
> The heisenbug that hindered Macport to use anything newer than LLVM 6 is a huge argument against this necro-maintenance.

That's an entirely different circumstance; not at all comparable to keeping an emacs version around that's just a year old.  
Also, it was the newest version of macport at that time that somehow only worked with LLVM6's code generation, not some old version we kept around for "necro-maintenance". It was simply a regular plain old bug.  
If anything, this is an argument *for* keeping old versions around because we wouldn't have been able to ship macport at all if llvm6 wasn't there for all that time. (Though I would certainly not advocate for keeping old versions around this long, even something as core and interchangeable as llvm.)

Even if emacs 28 had depended on some ancient version of some core library, we would simply drop it as soon as someone came around wanting to remove said library. Let's cross that bridge when we get there.

I too won't advocate for keeping every version of Emacs around forever but, in emacs terms, 29 is still quite new and 28 not very old. It's not an ecosystem that moves particularly fast (quite the opposite).
