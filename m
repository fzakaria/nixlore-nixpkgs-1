From: "TeofilC" <TeofilC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-modules/generic-builder.nix: Allow running Haskell tests as passthru.tests
Date: Wed, 02 Apr 2025 10:49:26 +0000
Message-ID: <305958.c2772179421@nixpkgs.nixlore.dev>
In-Reply-To: <305958@nixpkgs.nixlore.dev>
References: <305958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305958#issuecomment-2772179421
X-GitHub-Login: TeofilC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll try to pick this back up and integrate folks comments soon.

Given that we don't want to depend on `testTargets`, I'll make it so that if `testTargets` is empty then we will ask `./Setup` for the targets. This means that we will have one deriviation for all the tests but that seems OK
