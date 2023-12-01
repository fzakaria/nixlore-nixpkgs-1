From: "TheBrainScrambler" <TheBrainScrambler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pollymc: init at 8.0
Date: Fri, 01 Dec 2023 15:28:03 +0000
Message-ID: <270815.c1836307052@nixpkgs.nixlore.dev>
In-Reply-To: <270815@nixpkgs.nixlore.dev>
References: <270815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270815#issuecomment-1836307052
X-GitHub-Login: TheBrainScrambler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like you copied the PrismLauncher derivation and just made some minor changes to it. Maybe it would be better if there was a base which contains the common code between PrismLauncher and PollyMC to avoid duplication ? This would also allow to easily bring back old PolyMC into nixpkgs.
