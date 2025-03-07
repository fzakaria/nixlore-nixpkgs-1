From: "4z3" <4z3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: implement a secret vars store in nixpkgs
Date: Fri, 07 Mar 2025 12:06:44 +0000
Message-ID: <370444.c2706287370@nixpkgs.nixlore.dev>
In-Reply-To: <370444@nixpkgs.nixlore.dev>
References: <370444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370444#issuecomment-2706287370
X-GitHub-Login: 4z3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would be happy if someone has more inputs on this. As already said we already have generators themselves covered as a toplevel concept.

Why not? I see that https://github.com/NixOS/nixpkgs/pull/370444#issuecomment-2628816836 says
> we can't really call them generators, because that is already used by other parts of nixos

but I fail to see it being used as an option in NixOS by both looking the manual and by trying to define (and use) `options.generators`. So if there isn't a compelling reason against it, let's snatch that name.. :D
