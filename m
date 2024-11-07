From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] darwin: set the minimum version to macOS 11.3; nixos/doc/rl-2505: announce macOS version support policy
Date: Thu, 07 Nov 2024 23:10:49 +0000
Message-ID: <352129.c2463404653@nixpkgs.nixlore.dev>
In-Reply-To: <352129@nixpkgs.nixlore.dev>
References: <352129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352129#issuecomment-2463404653
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That’s an unrelated eval issue that I’ve just fixed, sorry! Rebased accordingly.

That said, this will rebuild literally every package, so running a full `nixpkgs-review` cycle is somewhat hopeless :) (But it can still help check for eval problems!)
