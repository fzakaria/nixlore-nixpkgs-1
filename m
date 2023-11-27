From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-23.11] armagetronad: 0.2.9.1.0 -> 0.2.9.1.1 + refactor
Date: Mon, 27 Nov 2023 20:41:34 +0000
Message-ID: <270303.c1828567783@nixpkgs.nixlore.dev>
In-Reply-To: <270303@nixpkgs.nixlore.dev>
References: <270303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270303#issuecomment-1828567783
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I mean that the executable was broken per #263244 (and we now have an installCheckPhase that should catch this in the future so we can properly mark broken) but the build worked. In any case thanks, limited blast radius.

And, yeah, just targeting 23.11 is fine since 23.05 is about to be EOL anyway.
