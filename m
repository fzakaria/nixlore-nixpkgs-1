From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv/generic/setup.sh: extract Make logic
Date: Mon, 09 Feb 2026 11:43:02 +0000
Message-ID: <298838.c3871230695@nixpkgs.nixlore.dev>
In-Reply-To: <298838@nixpkgs.nixlore.dev>
References: <298838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298838#issuecomment-3871230695
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure @ShamrockLee . I have it almost ready. While I wrote the docs, I was thinking: Maybe we should use the Bash function name `runConfigure` instead of `scriptConfigure`? The latter is confusing IMO especially when we have a `configureScript` variable. Also, `runConfigure` seems to be more inline with the other function names you introduced (`makeBuild`, `makeInstall` - generalized to `make$phase`).

Also, I hope you won't mind I'll squash my changes to your first commit, as the changes that introduce these new Bash functions should be documented in the same commit IMO.
