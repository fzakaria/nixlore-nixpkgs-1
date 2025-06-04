From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyyaml-ft: fix pname
Date: Wed, 04 Jun 2025 08:25:47 +0000
Message-ID: <413344.c2939094914@nixpkgs.nixlore.dev>
In-Reply-To: <413344@nixpkgs.nixlore.dev>
References: <413344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413344#issuecomment-2939094914
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hydra is almost constantly bottle-necked by counts of jobs, not by actual work on building them. (at least for *-linux)

I didn't know. How come?
@mweinelt Should we set `hydraPlatforms = [ ]` for Home Assistant tests?
