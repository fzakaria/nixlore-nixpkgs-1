From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] graphene-hardened-malloc: migrate to by-name, build light variant
Date: Thu, 18 Apr 2024 21:22:37 +0000
Message-ID: <266540.c2065346264@nixpkgs.nixlore.dev>
In-Reply-To: <266540@nixpkgs.nixlore.dev>
References: <266540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266540#issuecomment-2065346264
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased, rewrote descriptions. (more like pasted them from readme)

Also bumped the package from branch `12` to tag `2024040900` as upstream is using these tags to mark production-ready releases.

Regarding overriding buildPhase - I can't really think of anything better when it comes to how the upstream Makefile works, personally I would prefer to leave it as it is here unless someone has a better idea.
