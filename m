From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] 24.11 rename codeName to Vicuna
Date: Thu, 13 Jun 2024 07:11:45 +0000
Message-ID: <318511.r2114907281@nixpkgs.nixlore.dev>
In-Reply-To: <318511@nixpkgs.nixlore.dev>
References: <318511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318511#pullrequestreview-2114907281
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

IMO the argument that Vicuna is equivalent to Vicuña is like saying pinata is an accepted alternate spelling for piñata, or papier-mache is an OK way to spell papier-mâché — it's only okay ***in English*** because English words don't generally use diacritics and so it's deemed acceptable to render a word in another language that does use diacritics without diacritics. I find this approach overly Anglocentric.

On the technical side of things, yes, it sucks that it broke .NET, yes, it sucks that my BIOS firmware uses a font that renders it like Vicu�a. But had we never picked a codename that went beyond the bounds of 7-bit ASCII, that bug would have never been caught, due to the systemtic Anglocentric bias in tech itself — everyone uses English, so why bother testing anything beyond English? In that sense, the people that have to change are them, not us. 

And ñ is just part of the basic set of characters that fits within extended ASCII! Imagine what would happen had we picked something even more exotic...
