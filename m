From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.awkward-cpp: 46 -> 47
Date: Fri, 11 Jul 2025 19:38:01 +0000
Message-ID: <422523.c3063548795@nixpkgs.nixlore.dev>
In-Reply-To: <422523@nixpkgs.nixlore.dev>
References: <422523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422523#issuecomment-3063548795
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl is it on purpose that this package does not have `meta.platforms` set? This causes it not to be built by hydra, not to be built by r-ryantm, not to have rebuild labels, not to be built by regular nixpkgs-review - and ultimately also cause you not to be pinged properly for review (and thus the "needs reviewer" label).

Please consider adding `meta.platforms` :)
