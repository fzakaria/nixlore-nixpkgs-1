From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.mathcomp: 2.3.0 -> 2.4.0
Date: Tue, 15 Apr 2025 17:10:01 +0000
Message-ID: <398611.c2806905964@nixpkgs.nixlore.dev>
In-Reply-To: <398611@nixpkgs.nixlore.dev>
References: <398611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398611#issuecomment-2806905964
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe it is not unreasonable to involve the @NixOS/nix-formatting team in our dilemma.

Dear @NixOS/nix-formatting team, while we generally appreciate the job done by the formater, we believe that we have here an instance where we would like to either (very) locally disable it or provide a custom set of rules. Indeed, [here](https://github.com/NixOS/nixpkgs/pull/398611/files#diff-36131e948d42759f76c475fc1750d1c586e5eb6eb72887c3498d215c49652715R37-R54) we want a list of attribute sets to be interpreted and thus rendered as a n×m matrix (and not a (m·n)×1 matrix).

What would be the status of such a request: under study, future plan, not envisioned, etc? Best.
