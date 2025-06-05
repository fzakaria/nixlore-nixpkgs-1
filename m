From: "acuteaangle" <acuteaangle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crowdsec-firewall-bouncer: init at 0.0.33
Date: Thu, 05 Jun 2025 17:49:32 +0000
Message-ID: <412880.c2945476566@nixpkgs.nixlore.dev>
In-Reply-To: <412880@nixpkgs.nixlore.dev>
References: <412880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412880#issuecomment-2945476566
X-GitHub-Login: acuteaangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 412880`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- crowdsec-firewall-bouncer
```
error: hash mismatch in fixed-output derivation '/nix/store/xix9x1filik5k8wa7d91s9npf1npgx2y-source.drv':
         specified: sha256-59MWll8v00CF4WA53gjHZSTFc8hpYaHENg9O7LgTCrA=
            got:    sha256-4fxxAW2sXGNxjsc75fd499ciuN8tjGqlpRIaHYUXwQ0=
error: 1 dependencies of derivation '/nix/store/6mlx6g8sbk1fpax1yj51005niv5zm4gs-crowdsec-firewall-bouncer-0.0.33-go-modules.drv' failed to build
error: 2 dependencies of derivation '/nix/store/kanxa877yhg6p5ic3phyxlwibk4gz5sc-crowdsec-firewall-bouncer-0.0.33.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5ks9bcf2z8vdfmvj3awyhp6pj72m64sr-review-shell.drv' failed to build
```
  :white_check_mark: 7 packages built:

- eduke32
- nixpkgs-manual
- super-productivity
- veilid
- veilid.dev
- veilid.lib
- zizmor
