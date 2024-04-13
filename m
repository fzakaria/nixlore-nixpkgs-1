From: "Tom-Hubrecht" <Tom-Hubrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] crabfit: init at unstable-2023-08-02
Date: Sat, 13 Apr 2024 17:44:40 +0000
Message-ID: <300917.c2053713275@nixpkgs.nixlore.dev>
In-Reply-To: <300917@nixpkgs.nixlore.dev>
References: <300917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300917#issuecomment-2053713275
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The only thing missing for this pr is a vmTest I think, it's technically not required but it would put my mind at peace and differentiates "just" good packages from high quality packages.

There is `nixos/tests/crabfit.nix` now, I added it with the module, does it need to go into its own commit ?
