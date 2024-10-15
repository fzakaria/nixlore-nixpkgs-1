From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3{11,12}Packages.nose: drop
Date: Tue, 15 Oct 2024 07:40:26 +0000
Message-ID: <348699.c2413126485@nixpkgs.nixlore.dev>
In-Reply-To: <348699@nixpkgs.nixlore.dev>
References: <348699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348699#issuecomment-2413126485
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, phew, it’s not quite my fault: the file changed since I started that branch locally and “removed” the nose parameter from that location by moving it further down the file, and the accursed three‐way merge decided that we had made the same change and that therefore it was fine to drop mine. https://github.com/NixOS/nixpkgs/pull/348716 fixes it.
