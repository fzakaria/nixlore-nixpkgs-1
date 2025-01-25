From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fornalder: remove
Date: Sat, 25 Jan 2025 15:43:02 +0000
Message-ID: <376656.c2614007220@nixpkgs.nixlore.dev>
In-Reply-To: <376656@nixpkgs.nixlore.dev>
References: <376656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376656#issuecomment-2614007220
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does currently build, but the version in Nixpkgs is not compatible with the fetchCargoVendor mechanism, which we are urgently switching to across the board because Cargo 1.84.0, currently in staging, breaks FOD hashes from the fetchCargoTarball mechanism currently used by many packages including this one.  The last commit of this package does include a fetchCargoVendor-compatible lockfile, so we could update, but given the lack of maintenance this package is receiving both upstream and in Nixpkgs it seemed more likely than not to me that nobody was still using this package.
