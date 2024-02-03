From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vinegar: 1.5.9 -> 1.6.0
Date: Sat, 03 Feb 2024 09:51:03 +0000
Message-ID: <276396.c1925250029@nixpkgs.nixlore.dev>
In-Reply-To: <276396@nixpkgs.nixlore.dev>
References: <276396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276396#issuecomment-1925250029
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not exactly related to this PR, but since Roblox is a 64-bit game, shouldn't `wine64Packages` be enough, in place of `wineWowPackages` that pulls in 32-bit libraries?
(I'm not a Vinegar user and I don't play Roblox, it's just something I had in my mind)
