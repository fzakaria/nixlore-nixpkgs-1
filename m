From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/eval/compare/get-nixos-module-maintainers.nix: init
Date: Sat, 07 Jun 2025 17:50:37 +0000
Message-ID: <413097.c2952809779@nixpkgs.nixlore.dev>
In-Reply-To: <413097@nixpkgs.nixlore.dev>
References: <413097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413097#issuecomment-2952809779
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The PR originally targeted `maintainers/`. But the scope has now crept from moving it to `ci/`, to now fully integrating it with the GHA flow?

Hm, then I misunderstood your initial comment pinging CI owners. I had not only understood this to be well in scope, but to be the (only) purpose of this PR.

Sorry for the bad advice then, but a standalone script, supposed to be called manually, makes no sense in `ci/eval/compare`.

> I leave that for a followup PR.

What if that follow up PR merged the existing maintainers file and the new module-maintainers file, essentially removing the "call as standalone" part? Would that be a negative for you, because you consider calling this script manually a "feature"? Would you want the follow up work keep that?
