From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] cuda-modules: apply lessons learned from cross-compilation attempts
Date: Tue, 09 Apr 2024 23:30:01 +0000
Message-ID: <301416.c2046196190@nixpkgs.nixlore.dev>
In-Reply-To: <301416@nixpkgs.nixlore.dev>
References: <301416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301416#issuecomment-2046196190
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * I suggest that we leave the file moves (`setupCudaHook` -> `setupCuda`, `markFor...Hook` -> `markFor...`) for a separate PR, so that the current one can be reviewed properly

See #302694 (which is stacked on this PR).

> * I suggest that `logFromSetupHook` be wrapped into a `makeSetupHook` and moved to `pkgs/by-name`

I'll try this again later and see if I can get it to work.
