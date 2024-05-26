From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] teleport_15: 15.2.2 -> 15.3.7, teleport_14: 14.3.0 -> 14.3.20, teleport_13: remove
Date: Sun, 26 May 2024 11:52:17 +0000
Message-ID: <314573.c2132191598@nixpkgs.nixlore.dev>
In-Reply-To: <314573@nixpkgs.nixlore.dev>
References: <314573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314573#issuecomment-2132191598
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs-review` happy, macos 12 x86_64 & nixos x86_64. `passthru.tests` pass.

*However* if you're not certain that 13.x has 6 months more support planned, I'd suggest that now is the time to remove it, and we'll try backporting that removal to 24.05 so we don't have to support it until November.
