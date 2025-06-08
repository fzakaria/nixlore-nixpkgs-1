From: "0xdsqr" <0xdsqr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/build-support/node: add fetchBunDeps and bun build hooks
Date: Sun, 08 Jun 2025 23:51:29 +0000
Message-ID: <414837.c2954338423@nixpkgs.nixlore.dev>
In-Reply-To: <414837@nixpkgs.nixlore.dev>
References: <414837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414837#issuecomment-2954338423
X-GitHub-Login: 0xdsqr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @Eveeifyeve, which part specifically are you referring to? I hadn’t seen your MR until it was linked (probably should've searched), so I didn’t knowingly reuse any commits from it.

Since this wasn’t based on your branch, there’s no “original commit” from me to revert—just my own work so far. That said, if there’s meaningful overlap (I'll take a look shortly), I’m happy to credit you as a co-author to keep things fair l. If your commit aligns with what I’m doing, especially around fetchBunDeps, I can cherry-pick it directly to include your work. Otherwise, if the approaches are similar, co-authorship still might makes sense. 

That said, this might not land as cleanly as https://github.com/NixOS/nixpkgs/pull/376299, but the fetchBunDeps approach seems to be working, so I think there's still a solid path forward.
