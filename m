From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages: don't depend on setup hooks' bash eval (part with fewer rebuilds)
Date: Mon, 11 Nov 2024 07:22:26 +0000
Message-ID: <354811.c2467412460@nixpkgs.nixlore.dev>
In-Reply-To: <354811@nixpkgs.nixlore.dev>
References: <354811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354811#issuecomment-2467412460
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I set `settings reuse-build-failures --set false` on nixbuild.net to rebuild it, but the same test failed again.
> 
> That was on `master`? Or is master consistently building even when **not** taking it from the cache?

The failure happens when building `github:wolfgangwalther/nixpkgs/no-python-eval-master#legacyPackages.aarch64-linux.conan`.
