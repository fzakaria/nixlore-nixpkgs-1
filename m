From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faiss: Fix missing phase hooks, set `make -j` correctly
Date: Mon, 17 Jun 2024 03:07:41 +0000
Message-ID: <320382.c2172089875@nixpkgs.nixlore.dev>
In-Reply-To: <320382@nixpkgs.nixlore.dev>
References: <320382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320382#issuecomment-2172089875
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > you can use `buildFlags` to specify the build targets and then eliminate the `buildPhase` and then use `postBuild` to do the python only wheel build. likewise, in `installPhase` remove the call to `make` and move the contents to `postInstall` sans runHook.
> 
> @paparodeo I will leave that type of cleanup to somebody else, I'm only fixing what's wrong here due to being out of time for this weekend.

ok. superseded by https://github.com/NixOS/nixpkgs/pull/320419
