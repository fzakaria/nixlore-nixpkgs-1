From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package kanidm minor versions separately
Date: Wed, 06 Nov 2024 14:41:08 +0000
Message-ID: <353889.c2459934163@nixpkgs.nixlore.dev>
In-Reply-To: <353889@nixpkgs.nixlore.dev>
References: <353889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353889#issuecomment-2459934163
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream only provides one month of supported overlap, so this is a non-zero amount of extra effort for a limited period of time. I'm generally against this idea and if you want stability I think you should stay on the stable nixos release. 

Note that even on nixos stable we will need to upgrade between versions during its lifecycle in order to stay within the supported version windows. My current plan for this was to let the newer version bake for a bit and target the close to 30-day mark for updating nixos stable. For example, this means that 24.05 will be upgraded to 1.4.x at the end of November. 

While I understand the concerns about stability, this is a critical security component and it is imperative that we stay within what upstream supports.

https://kanidm.github.io/kanidm/stable/support.html
