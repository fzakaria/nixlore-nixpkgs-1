From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.{crypton,SHA}: disable tests on aarch32
Date: Wed, 08 Nov 2023 09:21:44 +0000
Message-ID: <266213.c1801393748@nixpkgs.nixlore.dev>
In-Reply-To: <266213@nixpkgs.nixlore.dev>
References: <266213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266213#issuecomment-1801393748
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you could debug exactly why the tests are failing (and prove that the tests are incorrect, not the library itself) on [GaloisInc/SHA#16](https://github.com/GaloisInc/SHA/issues/16), that would probably help get the upstream maintainer to respond faster.

Sadly, I have zero knowledge on how to do that. I simply want to use `virtualisation.oci-containers` module (which requires `shellcheck` package) to start my containers on armv7l-linux hardware
