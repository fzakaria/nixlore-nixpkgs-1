From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] berd: init at 0.6.5
Date: Sat, 12 Dec 2026 05:01:14 +0000
Message-ID: <580616.c7644942137@nixpkgs.nixlore.dev>
In-Reply-To: <580616@nixpkgs.nixlore.dev>
References: <580616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580616#issuecomment-7644942137
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`9836441`](https://github.com/Defelo/nixpkgs-review-gha/commit/98364414f134a272db65a6347e646c8afd1573ee))

Command: `nixpkgs-review pr 580616 -p berd -p block-catch -p berd.tests.sidecars -p berd.tests.goose-acp`
Commit: [`c4df9caadf9f61d071b4435e13a37468c635181d`](https://github.com/NixOS/nixpkgs/commit/c4df9caadf9f61d071b4435e13a37468c635181d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c4df9caadf9f61d071b4435e13a37468c635181d..pull/580616/head))
Merge: [`fd711fa7866500a2a8c466ad982aa84261814018`](https://github.com/NixOS/nixpkgs/commit/fd711fa7866500a2a8c466ad982aa84261814018)

Triggered by @kleinbem (1173376)
Logs: https://github.com/kleinbem/nixpkgs-review-gha/actions/runs/48929439229/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://kleinbem-nixpkgs-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    kleinbem-nixpkgs-review.cachix.org-1:JVJSauhW05AExFFqnrWtsfg4hxNieKFFq7tntGb63q4=
  ' \
  /nix/store/4f5j8wkj55rww9pn5rgc70yxdvdjh1af-berd-0.6.5 \
  /nix/store/2vcfj3nyha7lxkz5q2kgf30rlqqniv6v-berd-sidecars-test \
  /nix/store/f14k43hwjsqzzqbd8yiaxvyha5cnqkkv-berd-goose-acp-test
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://kleinbem-nixpkgs-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    kleinbem-nixpkgs-review.cachix.org-1:JVJSauhW05AExFFqnrWtsfg4hxNieKFFq7tntGb63q4=
  ' \
  /nix/store/pg57mxwi4sazlpapzm1093wpr0yc8gha-berd-sidecars-test \
  /nix/store/qq0lpvnh50cxscbnblmimhgrlfvlxp98-berd-goose-acp-test \
  /nix/store/jb46l46vd4fyx66v6308skid21fijw41-berd-0.6.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://kleinbem-nixpkgs-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    kleinbem-nixpkgs-review.cachix.org-1:JVJSauhW05AExFFqnrWtsfg4hxNieKFFq7tntGb63q4=
  ' \
  /nix/store/w1alw9jfrd07xg84f3hzrn5c6s98fmx5-block-catch-0.5.1 \
  /nix/store/ky0cljh0zykxwlcnpvi8dbdqyj83iamq-berd-0.6.5 \
  /nix/store/y6655cdv4v3lrrcrq47w9p3435ipw05l-berd-goose-acp-test \
  /nix/store/kkd7digzfilfzg8w0djr2my47dxp5c4s-berd-sidecars-test
```
---
### `x86_64-linux`
:white_check_mark: 2 tests built:

- berd.tests.sidecars
- berd.tests.goose-acp
:white_check_mark: 1 package built:

- berd

---
### `aarch64-linux`
:white_check_mark: 2 tests built:

- berd.tests.sidecars
- berd.tests.goose-acp
:white_check_mark: 1 package built:

- berd

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 tests built:

- berd.tests.goose-acp
- berd.tests.sidecars
:white_check_mark: 2 packages built:

- berd
- block-catch
