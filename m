From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steam: fix cross compiling
Date: Sat, 15 Jun 2024 00:09:55 +0000
Message-ID: <314455.c2168957068@nixpkgs.nixlore.dev>
In-Reply-To: <314455@nixpkgs.nixlore.dev>
References: <314455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314455#issuecomment-2168957068
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For something like this, it is really helpful to include how a reviewer should test the fixes.

eg: from an aarch64-linux: `NIXPKGS_ALLOW_UNFREE=1 nix-build -A pkgsCross.gnu64.steam`

Running into QT build failure.
