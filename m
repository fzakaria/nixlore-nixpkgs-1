From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.pyparted: fix build after update to 3.13.0
Date: Mon, 06 Nov 2023 22:52:26 +0000
Message-ID: <264228.c1796989612@nixpkgs.nixlore.dev>
In-Reply-To: <264228@nixpkgs.nixlore.dev>
References: <264228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264228#issuecomment-1796989612
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 264228` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built:

- python310Packages.pyparted
- python310Packages.pyparted.dist
- python311Packages.pyparted
- python311Packages.pyparted.dist

Fixes https://hydra.nixos.org/build/238977938, imports fine, and pdoc doesn't complain when traversing it. LGTM
