From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ruffle-bin: init at 2025-01-13 (#285887)
Date: Tue, 14 Jan 2025 19:15:21 +0000
Message-ID: <373520.c2590913481@nixpkgs.nixlore.dev>
In-Reply-To: <373520@nixpkgs.nixlore.dev>
References: <373520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373520#issuecomment-2590913481
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like the resolution in earlier issues was just that it’d take a simple build system tweak to build the part of Ruffle people actually use, or a simple patch to the build system to be able to build everything without pulling in the determinism feature in the player. I think that would be preferable to maintaining a parallel binary package.
