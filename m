From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mesh-llm-ffi, mesh-llm-nodejs: init at 0.81.0; python3Packages.mesh-llm: init at 0.76.1
Date: Wed, 02 Dec 2026 15:31:28 +0000
Message-ID: <582939.c7350470648@nixpkgs.nixlore.dev>
In-Reply-To: <582939@nixpkgs.nixlore.dev>
References: <582939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582939#issuecomment-7350470648
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261202153128.upvFrD366F27ghBO-C0k8u0Yk_fpxfGDCD7faidH970@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 582939`
Commit: [`1b418086a1a2fb045cbb2d168a6144695a28574b`](https://github.com/NixOS/nixpkgs/commit/1b418086a1a2fb045cbb2d168a6144695a28574b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1b418086a1a2fb045cbb2d168a6144695a28574b..pull/582939/head))
Merge: [`65ec6bae29bb54eb2e31cdc86e2e7d508b0be43d`](https://github.com/NixOS/nixpkgs/commit/65ec6bae29bb54eb2e31cdc86e2e7d508b0be43d)

Logs: https://github.com/kleinbem/nixpkgs-review-gha/actions/runs/46896265397, https://github.com/kleinbem/nixpkgs-review-gha/actions/runs/46903239405

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://kleinbem-nixpkgs-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    kleinbem-nixpkgs-review.cachix.org-1:JVJSauhW05AExFFqnrWtsfg4hxNieKFFq7tntGb63q4=
  ' \
  /nix/store/5g9vmkwlwxiqkn0xdzdhxlndn38qy595-python3.14-mesh-llm-0.76.1 \
  /nix/store/zxmr402xy8kz9pdxg3sx9hpb7dfagrrd-mesh-llm-nodejs-0.80.0 \
  /nix/store/1sljsaskbc6ls4fnvxmkih6jp3x6qmg9-python3.13-mesh-llm-0.76.1 \
  /nix/store/xlxl1aqk67vba0fbpg4630bghs3lxn9c-mesh-llm-ffi-0.80.0 \
  /nix/store/vaiwxsww94m62rs6rs4yk0an1s78gh39-python3.13-mesh-llm-0.76.1-dist \
  /nix/store/5dmdlh4qn0civ0aa1azkl2yaphgmybsz-python3.14-mesh-llm-0.76.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://kleinbem-nixpkgs-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    kleinbem-nixpkgs-review.cachix.org-1:JVJSauhW05AExFFqnrWtsfg4hxNieKFFq7tntGb63q4=
  ' \
  /nix/store/la3kivx44x5gr2gsp6pgbkq0iirir2yc-python3.13-mesh-llm-0.76.1 \
  /nix/store/gp958bbs5r6202b8nga1sqsrja2136sy-python3.13-mesh-llm-0.76.1-dist \
  /nix/store/2mpcwhlhfwgvw9dhx75ihp5ynxxi9yis-mesh-llm-nodejs-0.80.0 \
  /nix/store/d9lca9jirv9jc4mivwwi1jkgp8ls2anz-mesh-llm-ffi-0.80.0 \
  /nix/store/vcny27yjwjls9dc0mvsn8yapmfrxnqbq-python3.14-mesh-llm-0.76.1 \
  /nix/store/cym2apbx4zskg6ffjz645vkdjq4lx60d-python3.14-mesh-llm-0.76.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://kleinbem-nixpkgs-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    kleinbem-nixpkgs-review.cachix.org-1:JVJSauhW05AExFFqnrWtsfg4hxNieKFFq7tntGb63q4=
  ' \
  /nix/store/di7jqr5wml4bif900lkvqc8alzgzs76r-python3.14-mesh-llm-0.76.1 \
  /nix/store/ig1qg2398dhr19c21cdia5kln1nyxi1q-mesh-llm-ffi-0.80.0 \
  /nix/store/xcknkv62r7nxiai3wr3k3jc206ij8lnr-mesh-llm-nodejs-0.80.0 \
  /nix/store/grw5fchbk4vx3fcq5gia4gykwd1rc11i-python3.13-mesh-llm-0.76.1 \
  /nix/store/5fi2dxkzjpl2fypsx5jjaxs3kg1ncxas-python3.14-mesh-llm-0.76.1-dist \
  /nix/store/rfi65q8rs11fh6r19znxkb31v340l5np-python3.13-mesh-llm-0.76.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- mesh-llm-ffi
- python313Packages.mesh-llm
- python314Packages.mesh-llm
- mesh-llm-nodejs

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- mesh-llm-ffi
- python313Packages.mesh-llm
- python314Packages.mesh-llm
- mesh-llm-nodejs

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- mesh-llm-ffi
- mesh-llm-nodejs
- python313Packages.mesh-llm
- python314Packages.mesh-llm
