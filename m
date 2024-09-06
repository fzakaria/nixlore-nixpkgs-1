From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sdk-cpp: mark as broken on x86_64-darwin
Date: Fri, 06 Sep 2024 14:01:49 +0000
Message-ID: <340088.c2334127932@nixpkgs.nixlore.dev>
In-Reply-To: <340088@nixpkgs.nixlore.dev>
References: <340088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340088#issuecomment-2334127932
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FWIW Hydra just uses Rosetta 2 for `x86_64-darwin` so if you have `aarch64-darwin` like the community builder that’s just as good.

Yes, I know and maybe this failure is simply caused by the _emulation_...



> We can’t really mark this broken but I’ll try to reproduce on my local native `x86_64-darwin`.

Ok thank you. We should definitely double-check.
On a more general note, if some package is actually and verifiably not building, is there some reason to not explicitly mark it as `broken` ?
I ask this, because the time spent at sorting the failures reported by `nixpkgs-review` between actual regressions and false positives seems very unnecessary to me.
Are there some additional conditions that a package needs to meet before being marked as `broken`... despite not building ?
