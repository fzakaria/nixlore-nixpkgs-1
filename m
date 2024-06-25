From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcsx2: darwin support, add maintainer
Date: Tue, 25 Jun 2024 06:56:07 +0000
Message-ID: <320122.c2188123566@nixpkgs.nixlore.dev>
In-Reply-To: <320122@nixpkgs.nixlore.dev>
References: <320122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320122#issuecomment-2188123566
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilazy @afh reverted this PR to its previous state.

As stated in https://github.com/NixOS/nixpkgs/pull/320122#issuecomment-2185396923, some thinking is required to bring Metal shaders into the pipeline.
I don't thinks there's an immediate / obvious solution to this, so I suggest to go with option (4) from the previous comment, rather than having no Darwin support at all.

I'll bring this topic up on Matrix when I got some time 👍🏻
