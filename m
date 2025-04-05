From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnutls: drop lzip and lzo dependencies
Date: Sat, 05 Apr 2025 16:57:41 +0000
Message-ID: <396356.c2780959774@nixpkgs.nixlore.dev>
In-Reply-To: <396356@nixpkgs.nixlore.dev>
References: <396356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396356#issuecomment-2780959774
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

poking some more, the libidn2 here seems to be pulling the actual libidn indirectly. Why exactly there is a degree of indirection, i don't understand. Overlays? Wrapping? Not sure. But i now have more of an idea what to look for.

The `lzo` and `lzip` drops seem fine though, imo.
