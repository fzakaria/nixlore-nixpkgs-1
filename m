From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guile-git: 0.9.0 -> 0.10.0, modernize
Date: Fri, 11 Jul 2025 21:41:49 +0000
Message-ID: <424430.c3063945948@nixpkgs.nixlore.dev>
In-Reply-To: <424430@nixpkgs.nixlore.dev>
References: <424430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424430#issuecomment-3063945948
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 424430`

Logs: https://github.com/FedericoSchonborn/nixpkgs-review-gha/actions/runs/16229904909

Download packages from cache:

- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-424430-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://federicoschonborn.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  federicoschonborn.cachix.org-1:3uSAhXsNaOB0W3fRWBU4lVfHCCEXVPo4DMo2gnX1QGw=
  ' \
  /nix/store/nncj1k829nb6jgbcg1bk5znjg00l4m4m-guile-git-0.10.0 \
  /nix/store/36b8n8g15p3qbd78g5bxv03d2v7yzdl5-guix-1.4.0-unstable-2025-06-24
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-424430-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://federicoschonborn.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  federicoschonborn.cachix.org-1:3uSAhXsNaOB0W3fRWBU4lVfHCCEXVPo4DMo2gnX1QGw=
  ' \
  /nix/store/jf25c9islgppk0439k1zpal54gmz2k80-guile-git-0.10.0
```
---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- guile-git
- guix

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- guile-git

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- guile-git

---

Error logs: `aarch64-darwin`

guile-git
<pre>PASS: tests/submodule.scm - submodule-update
PASS: tests/submodule.scm - submodule-update with options
make[2]: Leaving directory '/nix/build/nix-build-guile-git-0.10.0.drv-5829-3886098835/source'
make[1]: *** [Makefile:1125: check-TESTS] Error 2
make[1]: *** Waiting for unfinished jobs....
PASS: git_diff_hunk
PASS: git_config_entry
PASS: git_proxy_options
PASS: git_indexer_progress
PASS: git_remote_callbacks
PASS: git_fetch_options
PASS: git_checkout_options
PASS: git_clone_options
PASS: git_submodule_update_options
PASS: git_remote_head
PASS: git_describe_options
PASS: git_describe_format_options
PASS: git_diff_options
make[1]: Leaving directory '/nix/build/nix-build-guile-git-0.10.0.drv-5829-3886098835/source'
make: *** [Makefile:1332: check-am] Error 2</pre>
