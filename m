From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nix-{gc,optimise}: make `dates` parameter more consistent
Date: Tue, 07 Jan 2025 17:18:35 +0000
Message-ID: <371483.c2575838336@nixpkgs.nixlore.dev>
In-Reply-To: <371483@nixpkgs.nixlore.dev>
References: <371483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371483#issuecomment-2575838336
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I didn't even know about that issue. If we can decide on the "correct" way I don't mind extending this PR to include autoUpgrade.

In my implementation I chose to make gc/optimise more relaxed about their inputs rather than deprecate something. Personally I am content if I can at least use a consistent format in my config, I don't mind which one it is.
