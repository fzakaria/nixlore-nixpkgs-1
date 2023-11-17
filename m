From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/bcachefs: soft-deprecate 'linuxPackages_testing_bcachefs'
Date: Fri, 17 Nov 2023 14:42:35 +0000
Message-ID: <267640.c1816551794@nixpkgs.nixlore.dev>
In-Reply-To: <267640@nixpkgs.nixlore.dev>
References: <267640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267640#issuecomment-1816551794
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > so I'm not sure what else there is to do
> 
> Maybe just wait for the branch-off?
> 
> I get that everyone wants the new stable to benefit from their new work, but the run to cram everything in last minute is creating considerable burden on release managers, for no clear benefit. (e.g. see the debacle around the new postgres version).
> 
> We're past the point now, where we should start focussing on fixing breakage, instead of potentially introducing new one. If there is even a sliver of doubt, just start looking at 24.05 instead.

I am not sure I am getting the context correct. Are you against dropping the linux kernel bcachefs package from the next release? This kernel won't receive any updates eventually while we do get new kernel versions backports for the normal kernels.
