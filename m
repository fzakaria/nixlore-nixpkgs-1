From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "python3Packages.mocket: 3.13.2 -> 3.13.4"
Date: Sat, 03 May 2025 21:14:34 +0000
Message-ID: <402824.c2848811489@nixpkgs.nixlore.dev>
In-Reply-To: <402824@nixpkgs.nixlore.dev>
References: <402824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402824#issuecomment-2848811489
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have both a short-term fix for Nix (disable the test) and the actual fix in upstream: https://github.com/mindflayer/python-mocket/pull/289 Closing since revert would be counterproductive.
