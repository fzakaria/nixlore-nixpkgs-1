From: "renesat" <renesat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.highspy: init at 1.7.2
Date: Thu, 08 Aug 2024 20:13:34 +0000
Message-ID: <333276.c2276577955@nixpkgs.nixlore.dev>
In-Reply-To: <333276@nixpkgs.nixlore.dev>
References: <333276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333276#issuecomment-2276577955
X-GitHub-Login: renesat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Isn't there `pkgs/by-name/hi/highs/package.nix` already? What is this doing differently?

HiGHS (`pkgs/by-name/hi/highs/package.nix`) is C library. I add python package. It's a Python binding of HiGHS.
They use same codebase. Maybe I need to use same src (like `inherit (highs) src;`)?
