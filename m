From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.fetchCargoTarball: dontConfigure (by default)
Date: Sat, 14 Dec 2024 17:53:00 +0000
Message-ID: <360540.c2543206782@nixpkgs.nixlore.dev>
In-Reply-To: <360540@nixpkgs.nixlore.dev>
References: <360540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360540#issuecomment-2543206782
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yea I should have checked that the same hash is obtained via `nix build -Lf. sile.cargoDeps --rebuild`... Sorry about that, I'll try to debug that.
