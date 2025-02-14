From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Move `lib` to a separate repository
Date: Fri, 14 Feb 2025 13:25:28 +0000
Message-ID: <381862.c2659335241@nixpkgs.nixlore.dev>
In-Reply-To: <381862@nixpkgs.nixlore.dev>
References: <381862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381862#issuecomment-2659335241
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fail to see a compelling reason to kill one of the strengths of nixpkgs, aka the monorepo. Maybe because I dont contribute to lib/ that much (might have added 5/6 functions and some tests). But I do spend a lot of time grepping for stuff in lib/ because nix is not typed and as a consequence, I often have to consult those functons to understand what's going on.

To me the main reason would be to have a smaller repo to clone when you dont need nixpkgs but it's already solved by nixpkgs.lib .
As for the other motivations, most of them apply to the whole of nixpkgs or for stuff that I haven't felt were a problem (once again I might be wrong, like is the stabilisation of interfaces a problem really ? I feel like we are now quite good at that).
