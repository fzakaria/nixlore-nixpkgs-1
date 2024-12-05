From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sweethome3d: fix list of platforms and darwin build
Date: Thu, 05 Dec 2024 11:45:30 +0000
Message-ID: <359837.c2520089220@nixpkgs.nixlore.dev>
In-Reply-To: <359837@nixpkgs.nixlore.dev>
References: <359837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359837#issuecomment-2520089220
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

*Technically* this package does not run on aarch64-darwin though. Obviously many people enable Rosetta on their systems, but this package is technically x86_64-darwin only.

You would still be able to use this package on `aarch64-darwin` by using `pkgsCross.x86_64-darwin.sweethome3d.application`.
