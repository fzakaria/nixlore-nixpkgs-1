From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash-language-server: use pnpm.fetchDeps instead of node2nix
Date: Thu, 13 Jun 2024 08:38:37 +0000
Message-ID: <317954.c2165008450@nixpkgs.nixlore.dev>
In-Reply-To: <317954@nixpkgs.nixlore.dev>
References: <317954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317954#issuecomment-2165008450
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this does not build on my machine
```
@nix { "action": "setPhase", "phase": "buildPhase" }
Running phase: buildPhase
Executing npmBuildHook

> compile
> tsc -b

Finished npmBuildHook
@nix { "action": "setPhase", "phase": "installPhase" }
Running phase: installPhase
Packages are copied from the content-addressable store to the virtual store.
  Content-addressable store is at: /build/tmp.j6SpMvrkRZ/v3
  Virtual store is at:             ../../nix/store/yhg3chw7ih4scbl2nqlvx4qrra0vc4px-bash-language-server-5.3.3/lib/bash-language-server/node_modules/.pnpm
Progress: resolved 0, reused 1, downloaded 0, added 0
Progress: resolved 236, reused 236, downloaded 0, added 0
 ERR_PNPM_NO_OFFLINE_META  Failed to resolve @babel/core@7.22.6 in package mirror /build/tmp.xNVHfbiuCT/.cache/pnpm/metadata/registry.npmjs.org/@babel/core.json

This error happened while installing a direct dependency of /build/source
Progress: resolved 236, reused 236, downloaded 0, added 0
```
