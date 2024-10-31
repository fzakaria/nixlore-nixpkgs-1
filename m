From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfsUnstable: 2.2.6 -> 2.3.0-rc2
Date: Thu, 31 Oct 2024 08:42:09 +0000
Message-ID: <352111.c2449328594@nixpkgs.nixlore.dev>
In-Reply-To: <352111@nixpkgs.nixlore.dev>
References: <352111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352111#issuecomment-2449328594
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right. If you take it to the extreme then we have to shut everything down to be "perfectly" secure. I fondly remember the security practices that become asinine and counter-productive even for their primary goals: where everyone keeps working against the security practices because nobody can get their job done (and go home on a Friday afternoon).

I'm adding this discussion to my list of examples where we can do better.

A big differentiator that I see is dealing with unstable and stable. Unstable can be more aggressive removing things but does need to take care to let people have a path forward from stable to stable+1.
