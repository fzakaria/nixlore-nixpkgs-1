From: "philipp-baumann" <philipp-baumann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rPackages.rsbml: fix build
Date: Mon, 06 May 2024 19:45:28 +0000
Message-ID: <305638.c2096782215@nixpkgs.nixlore.dev>
In-Reply-To: <305638@nixpkgs.nixlore.dev>
References: <305638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305638#issuecomment-2096782215
X-GitHub-Login: philipp-baumann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Guys, I don't think I can do much more for the darwin build, inless someone with hardware can help out. But at least it's a partial fix for linux. We can extend to darwin later. Can we go ahead and merge this? Should I change meta.platforms to linux only?

Sounds ok to me. I currently don't have the time to try-error dig into patching cmake config for darwin build, to not block things further i think its ok to merge from my side and extend to darwin later.
