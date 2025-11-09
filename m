From: "noiioiu" <noiioiu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.snappy: init at 3.2
Date: Sun, 09 Nov 2025 18:39:03 +0000
Message-ID: <415184.c3508668465@nixpkgs.nixlore.dev>
In-Reply-To: <415184@nixpkgs.nixlore.dev>
References: <415184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415184#issuecomment-3508668465
X-GitHub-Login: noiioiu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It'd be good to figure out how to get SnapPy to build on Darwin but I don't have a way to test it so I'd rather get this merged as is.

The problem was with cypari but that seems to be fixed now. I can try removing the "platforms" line from snappy/default.nix.
