From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "cosmic-comp: remove useXWayland option"
Date: Tue, 08 Apr 2025 09:12:12 +0000
Message-ID: <397040.c2785768316@nixpkgs.nixlore.dev>
In-Reply-To: <397040@nixpkgs.nixlore.dev>
References: <397040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397040#issuecomment-2785768316
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. I assumed since you didn't add to the conversation, you were okay with the change. That assumption was incorrect. Sorry about that.

This can be a valid assumption after some time has passed, but not after just a couple of days.  In this case I was on vacation Thursday–Monday, was still doing my best to keep up with Nixpkgs during that time, but wasn't as responsive as I usually am when I'm working on Nixpkgs virtually every day.  Assuming that people will always have the capacity to reply within a day is how you burn out contributors, because it means if you want to be heard you can't take a break.  My personal rule of thumb is to give it about a week, but very flexibly.  That's just what I do, but this was too short I think.

> Another point is that we had _no_ way of _officially_ consuming our packages until we had a NixOS module.

I'm not sure what "official" could mean in this context, but I'd been using the cosmic-comp package for years.  The fact that it wasn't easy doesn't mean it wasn't supported (although does mean that we could assume they weren't massively widely used for the purposes of breaking changes etc.).  But packages not used by NixOS modules aren't somehow unofficial or lesser.
