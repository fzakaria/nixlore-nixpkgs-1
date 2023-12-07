From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OVMFFull: remove legacy CSM attribute, add `tlsSupport`
Date: Thu, 07 Dec 2023 19:03:02 +0000
Message-ID: <272340.c1845941608@nixpkgs.nixlore.dev>
In-Reply-To: <272340@nixpkgs.nixlore.dev>
References: <272340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272340#issuecomment-1845941608
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but on pretty much every nixos rebuild it requires a twenty minute ovmf recompile

But this wouldn't be a problem if the same override is in nixpkgs, no? Because it would be a part of the already built derivations you wouldn't need to build it.

I think it's disingenuous to call it OVMFFull when it removes part of the capability. It may not be interesting to test CSM but it is a supported feature and is what I'd expect if I was requesting the full package.
