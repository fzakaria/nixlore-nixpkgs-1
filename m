From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amdvlk: 2024.Q2.1 -> 2024.Q2.2
Date: Fri, 07 Jun 2024 16:34:34 +0000
Message-ID: <317750.r2104975344@nixpkgs.nixlore.dev>
In-Reply-To: <317750@nixpkgs.nixlore.dev>
References: <317750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317750#pullrequestreview-2104975344
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Builds and works (`eval $(nix-build -A amdvlk.impureTests)` passes).

> By the way @Flakebi, is there a reason there is not already, `hardware.amdvlk.enable` option to configure [runtime settings](https://github.com/GPUOpen-Drivers/AMDVLK?tab=readme-ov-file#runtime-settings)?

Heh, good idea, I never thought about this.
Not sure when I get to look at this though 😅

Reviewed-by: Flakebi <Flakebi@users.noreply.github.com>
