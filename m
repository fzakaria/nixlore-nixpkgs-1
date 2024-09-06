From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cato-client: init at 5.2.1.1, nixos/cato-client: init
Date: Fri, 06 Sep 2024 01:04:38 +0000
Message-ID: <339533.r2284388824@nixpkgs.nixlore.dev>
In-Reply-To: <339533@nixpkgs.nixlore.dev>
References: <339533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339533#pullrequestreview-2284388824
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I believe the commonly accepted decision these days is to have the package in **pkgs/by-name**.

If you're certain about keeping it here, please link it in **pkgs/top-level/all-packages.nix**, as currently its inaccessible by the standard `pkgs.cato` entrypoint
