From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ratox: drop
Date: Sat, 10 May 2025 19:06:52 +0000
Message-ID: <405951.c2869115191@nixpkgs.nixlore.dev>
In-Reply-To: <405951@nixpkgs.nixlore.dev>
References: <405951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405951#issuecomment-2869115191
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The listed homepage (https://ratox.2f30.org/) is dead, and the version we ship is [an unstable version from 2018](https://git.2f30.org/ratox/commit/269f7f97fb374a8f9c0b82195c21de15b81ddbbb.html), with (unstable) updates since then being ignored.

The derivation itself is crusty: `with lib`, `--replace`, `sha256`, and an unstable version string that does not conform to the repology guidelines. The package also saw no maintenance since 2018 apart from occasional treewides. Updating it, it'd still be three years unmaintained upstream. Indeed, basically dead.

I see little interest being put into the package. However, we should cc @ehmry , the current listed maintainer of the package. They are active in nixpkgs still, so we might actually get an answer.
