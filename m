From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] 24.11 rename codeName to Vicuna
Date: Fri, 14 Jun 2024 00:12:45 +0000
Message-ID: <318511.c2166987771@nixpkgs.nixlore.dev>
In-Reply-To: <318511@nixpkgs.nixlore.dev>
References: <318511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318511#issuecomment-2166987771
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think, putting the inclusivity argument aside, there were predominantly two main viewpoints in this discussion so far:

a) The view that .NET should have supported Unicode in their HTTP headers handling long before this happened, and
b) The view that NixOS should switch the spelling to stop the current breakage for people who depend on .NET-based software.

These two views actually don't conflict with each other. We can accept that, yeah, it's 2024, how the heck is .NET the only one still stuck with US-ASCII only as of today? But, we can also accept that changing it to a plain n is the solution that we need for now, while the .NET ecosystem slowly rolls out the fixes.

If we can agree on this shared view, then there's no real need to keep this going — the debate's been had, the decision's done, we could revisit this once Vicuña's actually due for release.

Thoughts on the inclusivity argument
Honestly... I wouldn't elevate it that far. My problem is more with people justifying the change by saying the English spelling is right (it is not, it's a Spanish name and English should not have a say in how it's spelled), and with people who say we should just stick to plain ASCII like everyone else does because we are already used to normalizing words into ASCII (inertia). See my comment above for my reasoning against that.

I don't think anyone's *actually* insulted because the funny little tilde on the n was removed due to technical reasons, which is why while I find the mockery to be in particularly poor taste, I think there's a point to be had in not attaching that much symbolic value on that one glyph.

Silly proposal: if the cost of making everything that reads from `/etc/os-release` Unicode-aware is too much, how about 'Vicugna', the Latinized name used in the animal's binomial name, *Lama vicugna*? At least it's a translingual name recognized everywhere...
