From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3PackagesWithNumpy2: init
Date: Thu, 05 Sep 2024 20:42:15 +0000
Message-ID: <339657.c2332595560@nixpkgs.nixlore.dev>
In-Reply-To: <339657@nixpkgs.nixlore.dev>
References: <339657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339657#issuecomment-2332595560
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This solution is still a bit weird, but a bit more acceptable, and definitely better then some other proposals that were raised. I wonder if @mweinelt can share with us how severe were the breakages in the last python updates cycle? Since these changes have to go through staging anyway, why not make `numpy = numpy_2` and see how many new failures we see Hydra in the upcoming `staging-next` cycle?
