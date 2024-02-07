From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/netmaker: init alongside it's dependencies
Date: Wed, 07 Feb 2024 11:37:11 +0000
Message-ID: <283768.c1931858882@nixpkgs.nixlore.dev>
In-Reply-To: <283768@nixpkgs.nixlore.dev>
References: <283768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283768#issuecomment-1931858882
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sad as it is I think the best course is to close this even though much work was done, because:
- I guess there is a lot more work to do to get the licensed installation to work,
- it is not usable at all unless you have all peers exposed directly to internet on a public IP (which defeats the purpose of VPN)
- there is no point putting something that doesn't work into nixpkgs

If anybody wants to follow through with it, feel free to reuse the code and finish in another PR.
