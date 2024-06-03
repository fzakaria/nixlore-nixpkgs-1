From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdr-j-fm: init at 3.16-unstable-2023-12-07
Date: Mon, 03 Jun 2024 12:19:32 +0000
Message-ID: <316852.c2145056044@nixpkgs.nixlore.dev>
In-Reply-To: <316852@nixpkgs.nixlore.dev>
References: <316852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316852#issuecomment-2145056044
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can put it under `pkgs/by-name`, but then call it from `all-packages.nix` with `libsForQt5.callPackage`

On a 2nd thought, are you sure that's the correct thing to do? It fails currently:

https://github.com/NixOS/nixpkgs/actions/runs/9349951140/job/25732383548
