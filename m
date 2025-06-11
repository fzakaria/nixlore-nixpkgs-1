From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos_render_docs: fix weird rendered UTF-8 arrows to ASCII ones
Date: Wed, 11 Jun 2025 17:20:46 +0000
Message-ID: <415845.c2963610181@nixpkgs.nixlore.dev>
In-Reply-To: <415845@nixpkgs.nixlore.dev>
References: <415845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415845#issuecomment-2963610181
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The chevrons (angle brackets, not arrows) are typographically correct though (not the HTML less-than `>`) and are widely used in technical literature to signify parameters. Also it's decidedly distinct from any computer language syntax elements. And it renders exactly as expected. The spacing looks slightly weird but that's due to the monospace font, this is unavoidable.

I'm not gonna die on that hill, but there's no strong technical reason for this change.
