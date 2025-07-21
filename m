From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aliases: make aliases supported for 2 years/4 releases
Date: Mon, 21 Jul 2025 00:24:31 +0000
Message-ID: <414656.c3094940345@nixpkgs.nixlore.dev>
In-Reply-To: <414656@nixpkgs.nixlore.dev>
References: <414656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414656#issuecomment-3094940345
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just found this.  (Of course I only bothered to look after making #427017...)

I think some clarity would be nice, but 2 years seems long. I'd propose:
* All aliases (except the ones that we intend to keep permanently) are transitioned to warnings. (Either through #414658 or #427017.)
* Any alias can become a warning at any time.
* A warning can become a throw after 1-3 release cycles. (I think I'd lean towards 1 or 2, but perhaps 3.)
* Consistent with the policy that "all broken packages... will be removed after a full NixOS release cycle" (RFC 180), a throw can be dropped after 1 release cycle.
