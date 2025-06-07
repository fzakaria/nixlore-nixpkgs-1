From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildOctavePackage: add passthru tests
Date: Sat, 07 Jun 2025 18:57:04 +0000
Message-ID: <411718.r2907674446@nixpkgs.nixlore.dev>
In-Reply-To: <411718@nixpkgs.nixlore.dev>
References: <411718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411718#pullrequestreview-2907674446
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR @pbsds! I was too thinking of doing something like this in the past, but never had the will power to do so. @KarlJoad Do you think it would be possible to use add (by default) a `checkPhase` that would check that would run a `pkg install`?
