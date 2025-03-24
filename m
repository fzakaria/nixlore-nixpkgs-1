From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: keep machine cflags if the same target is passed
Date: Mon, 24 Mar 2025 09:50:47 +0000
Message-ID: <391944.c2747512766@nixpkgs.nixlore.dev>
In-Reply-To: <391944@nixpkgs.nixlore.dev>
References: <391944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391944#issuecomment-2747512766
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds sensible.

Could you split `needsTarget` -> `targetPassed` into its own commit before changing the logic? Otherwise it's a bit difficult to see what the actual logic change being made here is.
