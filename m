From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: update stackage and hackage
Date: Wed, 03 Jul 2024 11:16:46 +0000
Message-ID: <321948.c2205836171@nixpkgs.nixlore.dev>
In-Reply-To: <321948@nixpkgs.nixlore.dev>
References: <321948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321948#issuecomment-2205836171
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>[[📱✅]](https://hydra.nixos.org/build/263899268) [[🐧❗]](https://hydra.nixos.org/build/263880443) [haskellPackages.massiv](https://hydra.nixos.org/eval/1807381?filter=haskellPackages.massiv) @sheepforce
>[[📱✅]](https://hydra.nixos.org/build/263879544) [[🐧❗]](https://hydra.nixos.org/build/263886869) [haskellPackages.massiv-io](https://hydra.nixos.org/eval/1807381?filter=haskellPackages.massiv-io) @sheepforce
>[[📱✅]](https://hydra.nixos.org/build/263904322) [[🐧❗]](https://hydra.nixos.org/build/263902609) [haskellPackages.massiv-test](https://hydra.nixos.org/eval/1807381?filter=haskellPackages.massiv-test) @sheepforce

I can not reproduce Massiv's test failures https://hydra.nixos.org/eval/1807381?filter=haskellPackages.massiv neither on my locale machine nor on our Hydra. The error is a single test timing out in the `scheduler` dependency. May this simply be an overloaded Hydra build server?
