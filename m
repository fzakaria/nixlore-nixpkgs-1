From: "RomeoV" <RomeoV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.mlflow: add `setuptools` to `propagatedBuildInputs`
Date: Wed, 31 Jul 2024 18:07:34 +0000
Message-ID: <330747.c2261095185@nixpkgs.nixlore.dev>
In-Reply-To: <330747@nixpkgs.nixlore.dev>
References: <330747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330747#issuecomment-2261095185
X-GitHub-Login: RomeoV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think there's some confusion here. My comment above is just evaluating from `nixpkgs` without my proposed change. Sorry, maybe that was confusing. (I thought you suggested that `mlflow` works fine on another version, so I should just use that).

So I think my proposed change should fix it on all versions.

However, running `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"` does throw some error, but imo they seem unrelated to my patch? Not sure about that though.

I'm running the above "tests", i.e. `nix-shell -p python311Packages.mlflow --run "mlflow server"` now with my changes. Takes a while to build everything on my laptop though.
