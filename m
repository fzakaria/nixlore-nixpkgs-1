From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btop: enable amd gpu support
Date: Sun, 24 Mar 2024 13:20:44 +0000
Message-ID: <298135.c2016808255@nixpkgs.nixlore.dev>
In-Reply-To: <298135@nixpkgs.nixlore.dev>
References: <298135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298135#issuecomment-2016808255
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~Haven't tested it (yet)~, but doesn't this already bring and GPU support? https://github.com/NixOS/nixpkgs/pull/296468

Or what was missing on the other?

edit: I did some tests on my hardware, and i am not sure why the other pr is not yet enough it is working fine at my desktop gpu (7900XT) and laptop apu (5600U) 

So i dont say that i dont like the PR from what it does and also think that adding a wrapper with rocm on the library path is nicer than patchelfing the final binary (personal opinion).
So but from my tests we dont need both as far as i can tell.
