From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] heroic-unwrapped: 2.16.1 -> 2.17.1
Date: Fri, 06 Jun 2025 01:46:54 +0000
Message-ID: <414388.c2947711814@nixpkgs.nixlore.dev>
In-Reply-To: <414388@nixpkgs.nixlore.dev>
References: <414388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414388#issuecomment-2947711814
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 414388`
Commit: `fb3ee98e5e350bba3bdb9ccff7c023b94cc4c809`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- heroic
- heroic-unwrapped
```
these 6 derivations will be built:
  /nix/store/qjb9zcbwscqxx8jml03jvw5hjwf2qvyc-heroic-unwrapped-pnpm-deps.drv
  /nix/store/bzs2bfw1n9wc3gg4agvmwnbz7mdcss2a-heroic-unwrapped-2.17.1.drv
  /nix/store/30l6251nvv3zi8rrvx5zwvqmnyysf08j-heroic-2.17.1-fhsenv-rootfs.drv
  /nix/store/xh07yd2sf4scjq775gcxjh0y04ar13j9-heroic-2.17.1-bwrap.drv
  /nix/store/7xw58n3srmszklg34pawkm7k2h9ddmm1-heroic-2.17.1.drv
  /nix/store/r6fgxqbf61pkvxsnvzhn9rymmlgaxpj8-review-shell.drv
resolved derivation: '/nix/store/qjb9zcbwscqxx8jml03jvw5hjwf2qvyc-heroic-unwrapped-pnpm-deps.drv' -> '/nix/store/3lvra7fb18n8yrccxzc6mr1kjbjz1pdg-heroic-unwrapped-pnpm-deps.drv'
heroic-unwrapped-pnpm-deps> building '/nix/store/3lvra7fb18n8yrccxzc6mr1kjbjz1pdg-heroic-unwrapped-pnpm-deps.drv'
heroic-unwrapped-pnpm-deps> Running phase: unpackPhase
heroic-unwrapped-pnpm-deps> unpacking source archive /nix/store/ndfn05z4sznfajjimd01z5k33gdrkw43-source
heroic-unwrapped-pnpm-deps> source root is source
heroic-unwrapped-pnpm-deps> Running phase: patchPhase
heroic-unwrapped-pnpm-deps> Running phase: updateAutotoolsGnuConfigScriptsPhase
heroic-unwrapped-pnpm-deps> Running phase: installPhase
heroic-unwrapped-pnpm-deps> /tmp/nix-build-heroic-unwrapped-pnpm-deps.drv-0 /tmp/nix-build-heroic-unwrapped-pnpm-deps.drv-0/source
heroic-unwrapped-pnpm-deps> /tmp/nix-build-heroic-unwrapped-pnpm-deps.drv-0/source
heroic-unwrapped-pnpm-deps>  ERROR  packages field missing or empty
heroic-unwrapped-pnpm-deps> For help, run: pnpm help config
error: builder for '/nix/store/3lvra7fb18n8yrccxzc6mr1kjbjz1pdg-heroic-unwrapped-pnpm-deps.drv' failed with exit code 1;
       last 10 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/ndfn05z4sznfajjimd01z5k33gdrkw43-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: installPhase
       > /tmp/nix-build-heroic-unwrapped-pnpm-deps.drv-0 /tmp/nix-build-heroic-unwrapped-pnpm-deps.drv-0/source
       > /tmp/nix-build-heroic-unwrapped-pnpm-deps.drv-0/source
       >  ERROR  packages field missing or empty
       > For help, run: pnpm help config
       For full logs, run:
         nix log /nix/store/3lvra7fb18n8yrccxzc6mr1kjbjz1pdg-heroic-unwrapped-pnpm-deps.drv

```
