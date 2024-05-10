From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ryzen-monitor-ng: excise (obsolete) binaries from upstream source
Date: Fri, 10 May 2024 07:08:23 +0000
Message-ID: <310507.c2104027132@nixpkgs.nixlore.dev>
In-Reply-To: <310507@nixpkgs.nixlore.dev>
References: <310507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310507#issuecomment-2104027132
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-review fault:

```
error:
       … while querying the derivation named 'ryzen-monitor-ng-2.0.5-unstable-2023-11-05'

       … while calling the 'getAttr' builtin

         at /builtin/derivation.nix:19:19: (source not available)

       … while calling the 'derivationStrict' builtin

         at /builtin/derivation.nix:9:12: (source not available)

       … while evaluating derivation 'ryzen-monitor-ng-2.0.5-unstable-2023-11-05'
         whose name attribute is located at /home/cryolitia/.cache/nixpkgs-review/pr-310507/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:331:7

       … while evaluating attribute 'src' of derivation 'ryzen-monitor-ng-2.0.5-unstable-2023-11-05'

         at /home/cryolitia/.cache/nixpkgs-review/pr-310507/nixpkgs/pkgs/by-name/ry/ryzen-monitor-ng/package.nix:10:3:

            9|   # adds support for Matisse AMD CPUs.
           10|   src = lib.cleanSource (fetchFromGitHub {
             |   ^
           11|     owner = "plasmin";

       error: cannot build '/nix/store/77y3gs2h9fm1wv4py3790my4bx7ba90x-source.drv^out' during evaluation because the option 'allow-import-from-derivation' is disabled
https://github.com/NixOS/nixpkgs/pull/310507 failed to build: Failed to list packages: nix-env failed with exit code 1
```

seems the same problem that ofborg fault......
