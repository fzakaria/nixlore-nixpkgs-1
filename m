From: "sliedes" <sliedes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.watchdog: Disable failing test (too many open files)
Date: Thu, 12 Jun 2025 13:33:38 +0000
Message-ID: <416145.c2966738527@nixpkgs.nixlore.dev>
In-Reply-To: <416145@nixpkgs.nixlore.dev>
References: <416145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416145#issuecomment-2966738527
X-GitHub-Login: sliedes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream bug: https://github.com/gorakhargosh/watchdog/issues/1095

Here the same change is done for a single package in nixpkgs that depends on this:

https://github.com/NixOS/nixpkgs/blob/ba8c11452c49cc36255e06273432bc8cb2e75065/pkgs/by-name/ed/edmarketconnector/package.nix#L16
