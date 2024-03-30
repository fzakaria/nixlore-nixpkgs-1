From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add buildDubPackage and dub-to-nix for building dub based packages
Date: Sat, 30 Mar 2024 11:27:17 +0000
Message-ID: <299618.c2028019612@nixpkgs.nixlore.dev>
In-Reply-To: <299618@nixpkgs.nixlore.dev>
References: <299618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299618#issuecomment-2028019612
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay I added an actual commit for `serve-d` (but if it's not in the scope of the PR, I'll move it to another PR)

Other than that, I removed `extraDubDeps` and I moved `makeDubDep` to be internal-only. We can expose `makeDubDep` in the future, but it's unlikely that that's ever going to be needed.

I added some comments for the build helper's parameters, even if it's not proper docs, it exists at least.
