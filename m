From: "ser" <ser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] peertube: 6.3.3 -> 7.0.1
Date: Tue, 25 Feb 2025 13:10:27 +0000
Message-ID: <377362.c2681936203@nixpkgs.nixlore.dev>
In-Reply-To: <377362@nixpkgs.nixlore.dev>
References: <377362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377362#issuecomment-2681936203
X-GitHub-Login: ser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nixpetb1 ✅ 9s Evaluated nixpetb1
nixpetb1 ❌ 4s Build failed: Child process exited with error code: 1
[ERROR] Failed to complete requested operation - Last 1 lines of logs:
[ERROR]  failure) Child process exited with error code: 1
[ERROR] Failed to build nixpetb1 - Last 20 lines of logs:
[ERROR]   stderr)        > Running phase: patchPhase
[ERROR]   stderr)        > Running phase: updateAutotoolsGnuConfigScriptsPhase
[ERROR]   stderr)        > Running phase: configurePhase
[ERROR]   stderr)        > no configure script, doing nothing
[ERROR]   stderr)        > Running phase: buildPhase
[ERROR]   stderr)        > yarn config v1.22.22
[ERROR]   stderr)        > success Set "yarn-offline-mirror" to "/nix/store/mp1gss7vxmj6spyc2pq15lrx1990rbj2-offline".
[ERROR]   stderr)        > Done in 0.02s.
[ERROR]   stderr)        > yarn install v1.22.22
[ERROR]   stderr)        > [1/4] Resolving packages...
[ERROR]   stderr)        > [2/4] Fetching packages...
[ERROR]   stderr)        > error Can't make a request in offline mode ("https://registry.yarnpkg.com/_types_qs___qs_6.9.17.tgz")
[ERROR]   stderr)        > info Visit https://yarnpkg.com/en/docs/cli/install for documentation about this command.
[ERROR]   stderr)        For full logs, run 'nix-store -l /nix/store/52cqgd18slhny3zhi0glmrhw1p32mpch-peertube-7.0.1.drv'.
[ERROR]   stderr) error: 1 dependencies of derivation '/nix/store/y0z1d6fnj2a7vg8vhzpbrphbnsdx2dwl-nginx.conf.drv' failed to build
[ERROR]   stderr) error: 1 dependencies of derivation '/nix/store/03davy9q9azryv8aqz6842c81hdy08xy-peertube.env.drv' failed to build
[ERROR]   stderr) error: 1 dependencies of derivation '/nix/store/p4klbszyhddm3x0hzgr6918inczagvnw-system-path.drv' failed to build
[ERROR]   stderr) error: 1 dependencies of derivation '/nix/store/wkzriplm34fn8cphwcang2l4z338y7sn-unit-peertube.service.drv' failed to build
[ERROR]   stderr) error: 1 dependencies of derivation '/nix/store/3hyl40mp9lv090cfhd5lfgdzaq5461l0-nixos-system-nixpetb-lxc-25.05beta754461.d74a2335ac9c.drv' failed to build
[ERROR]  failure) Child process exited with error code: 1
```
