From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shell_gpt: 1.0.1 -> 1.4.0
Date: Sat, 16 Mar 2024 18:49:15 +0000
Message-ID: <296104.c2002086060@nixpkgs.nixlore.dev>
In-Reply-To: <296104@nixpkgs.nixlore.dev>
References: <296104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296104#issuecomment-2002086060
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The `instructor` commit name should be `python311Packages.instructor: init at 0.6.4`
> > Thanks again for pulling in AI/ML packages -- I was in the process of pulling in crewAI when I discovered it needed `instructor`.
> 
> What's the advantage over `python3.pkgs.instructor`? Both point to the same derivation, so ofborg will find it. We have used this in commit messages for years.

Today I learned. :) Thank you.
