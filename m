From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python3Packages: don't propagate numpy_1 if also numpy_2 is supported
Date: Thu, 05 Sep 2024 03:50:33 +0000
Message-ID: <338334.c2330541045@nixpkgs.nixlore.dev>
In-Reply-To: <338334@nixpkgs.nixlore.dev>
References: <338334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338334#issuecomment-2330541045
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just passing by, but I do agree that this isn't great because it breaks downstream packages, requiring people to add numpy to their own non-Nixpkgs derivations to get them to build again. I can't imagine doing this for all packages with new versions, and from what I can tell, there's nothing special about numpy's new version.

I do like @dotlambda's https://github.com/NixOS/nixpkgs/pull/327446#issuecomment-2323417416 to just get a single package for Numpy 2. https://github.com/NixOS/nixpkgs/pull/339657 also seems nice, I left some comments.
