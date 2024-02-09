From: "sertel" <sertel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] coqPackages.mathcomp-analysis: 0.6.6 -> 1.0.0
Date: Fri, 09 Feb 2024 13:30:27 +0000
Message-ID: <285276.c1935932173@nixpkgs.nixlore.dev>
In-Reply-To: <285276@nixpkgs.nixlore.dev>
References: <285276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285276#issuecomment-1935932173
X-GitHub-Login: sertel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@proux01 no problem. I merged your branch into mine instead of cherry-picking. I hope this is also ok.

I feel like there is another lesson learned:
Putting no upper bound into the release notes when depending on a library/module that has not yet reached 1.X might not be desirable. This actually says that one assumes backward compatibility which the library depending on might not be able to achieve.
