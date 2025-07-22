From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] overseerr: init at 1.34.0
Date: Tue, 22 Jul 2025 10:17:39 +0000
Message-ID: <399266.c3102069581@nixpkgs.nixlore.dev>
In-Reply-To: <399266@nixpkgs.nixlore.dev>
References: <399266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399266#issuecomment-3102069581
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 399266`

Logs: https://github.com/GaetanLepage/nixpkgs-review-gha/actions/runs/16441185955

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 package built:

- overseerr

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 package built:

- overseerr

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- overseerr

---

Error logs: `x86_64-darwin`

overseerr
<pre>gyp ERR! stack at ChildProcess._handle.onexit (node:internal/child_process:293:12)
gyp ERR! System Darwin 23.6.0
gyp ERR! command "/nix/store/4w47135rza25rjmfq247x63qlm92v4j1-nodejs-22.17.0/bin/node" "/nix/store/rya2x8187b8j6cd6dbskcw8bjaa3qhh5-node-gyp-11.2.0/lib/node_modules/node-gyp/bin/node-gyp.js" "configure" "--build-from-source" "--nodedir=/nix/store/4w47135rza25rjmfq247x63qlm92v4j1-nodejs-22.17.0" "--prefer-offline" "--module=/nix/store/pr5yn1wzd7y4dqjqkcx9d4w9s0kaqmm1-overseerr-1.34.0/lib/node_modules/overseerr/node_modules/bcrypt/lib/binding/napi-v3/bcrypt_lib.node" "--module_name=bcrypt_lib" "--module_path=/nix/store/pr5yn1wzd7y4dqjqkcx9d4w9s0kaqmm1-overseerr-1.34.0/lib/node_modules/overseerr/node_modules/bcrypt/lib/binding/napi-v3" "--napi_version=10" "--node_abi_napi=napi" "--napi_build_version=3" "--node_napi_label=napi-v3" "--nodedir=/nix/store/4w47135rza25rjmfq247x63qlm92v4j1-nodejs-22.17.0"
gyp ERR! cwd /nix/store/pr5yn1wzd7y4dqjqkcx9d4w9s0kaqmm1-overseerr-1.34.0/lib/node_modules/overseerr/node_modules/bcrypt
gyp ERR! node -v v22.17.0
gyp ERR! node-gyp -v v11.2.0
gyp ERR! not ok
[error] build error
[error] stack Error: Failed to execute '/nix/store/4w47135rza25rjmfq247x63qlm92v4j1-nodejs-22.17.0/bin/node /nix/store/rya2x8187b8j6cd6dbskcw8bjaa3qhh5-node-gyp-11.2.0/lib/node_modules/node-gyp/bin/node-gyp.js configure --build-from-source --nodedir=/nix/store/4w47135rza25rjmfq247x63qlm92v4j1-nodejs-22.17.0 --prefer-offline --module=/nix/store/pr5yn1wzd7y4dqjqkcx9d4w9s0kaqmm1-overseerr-1.34.0/lib/node_modules/overseerr/node_modules/bcrypt/lib/binding/napi-v3/bcrypt_lib.node --module_name=bcrypt_lib --module_path=/nix/store/pr5yn1wzd7y4dqjqkcx9d4w9s0kaqmm1-overseerr-1.34.0/lib/node_modules/overseerr/node_modules/bcrypt/lib/binding/napi-v3 --napi_version=10 --node_abi_napi=napi --napi_build_version=3 --node_napi_label=napi-v3 --nodedir=/nix/store/4w47135rza25rjmfq247x63qlm92v4j1-nodejs-22.17.0' (1)
    at ChildProcess.<anonymous> (/nix/store/ix0a490vykay7hj5nr7dif6n6db4m2cd-node-pre-gyp-2.0.1/lib/node_modules/@mapbox/node-pre-gyp/lib/util/compile.js:89:23)
    at ChildProcess.emit (node:events:518:28)
    at maybeClose (node:internal/child_process:1101:16)
    at ChildProcess._handle.onexit (node:internal/child_process:304:5)
[error] System Darwin 23.6.0
[error] command "/nix/store/4w47135rza25rjmfq247x63qlm92v4j1-nodejs-22.17.0/bin/node" "/nix/store/ix0a490vykay7hj5nr7dif6n6db4m2cd-node-pre-gyp-2.0.1/lib/node_modules/@mapbox/node-pre-gyp/bin/node-pre-gyp" "rebuild" "--build-from-source" "--nodedir=/nix/store/4w47135rza25rjmfq247x63qlm92v4j1-nodejs-22.17.0" "--prefer-offline"
[error] cwd /nix/store/pr5yn1wzd7y4dqjqkcx9d4w9s0kaqmm1-overseerr-1.34.0/lib/node_modules/overseerr/node_modules/bcrypt
[error] node -v v22.17.0
[error] node-pre-gyp -v v2.0.1
[error] not ok
Failed to execute '/nix/store/4w47135rza25rjmfq247x63qlm92v4j1-nodejs-22.17.0/bin/node /nix/store/rya2x8187b8j6cd6dbskcw8bjaa3qhh5-node-gyp-11.2.0/lib/node_modules/node-gyp/bin/node-gyp.js configure --build-from-source --nodedir=/nix/store/4w47135rza25rjmfq247x63qlm92v4j1-nodejs-22.17.0 --prefer-offline --module=/nix/store/pr5yn1wzd7y4dqjqkcx9d4w9s0kaqmm1-overseerr-1.34.0/lib/node_modules/overseerr/node_modules/bcrypt/lib/binding/napi-v3/bcrypt_lib.node --module_name=bcrypt_lib --module_path=/nix/store/pr5yn1wzd7y4dqjqkcx9d4w9s0kaqmm1-overseerr-1.34.0/lib/node_modules/overseerr/node_modules/bcrypt/lib/binding/napi-v3 --napi_version=10 --node_abi_napi=napi --napi_build_version=3 --node_napi_label=napi-v3 --nodedir=/nix/store/4w47135rza25rjmfq247x63qlm92v4j1-nodejs-22.17.0' (1)</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- overseerr

---

Error logs: `aarch64-darwin`

overseerr
<pre>gyp ERR! stack at ChildProcess._handle.onexit (node:internal/child_process:293:12)
gyp ERR! System Darwin 23.6.0
gyp ERR! command "/nix/store/gaq6v57mm40g1974hyg1vvxgzxqh16af-nodejs-22.17.0/bin/node" "/nix/store/pvf41frhxz7ng588nx6dj9pckw4zckzr-node-gyp-11.2.0/lib/node_modules/node-gyp/bin/node-gyp.js" "configure" "--build-from-source" "--nodedir=/nix/store/gaq6v57mm40g1974hyg1vvxgzxqh16af-nodejs-22.17.0" "--prefer-offline" "--module=/nix/store/l3z53v8k0d63f2a5njwdf1hvd0fb8g0q-overseerr-1.34.0/lib/node_modules/overseerr/node_modules/bcrypt/lib/binding/napi-v3/bcrypt_lib.node" "--module_name=bcrypt_lib" "--module_path=/nix/store/l3z53v8k0d63f2a5njwdf1hvd0fb8g0q-overseerr-1.34.0/lib/node_modules/overseerr/node_modules/bcrypt/lib/binding/napi-v3" "--napi_version=10" "--node_abi_napi=napi" "--napi_build_version=3" "--node_napi_label=napi-v3" "--nodedir=/nix/store/gaq6v57mm40g1974hyg1vvxgzxqh16af-nodejs-22.17.0"
gyp ERR! cwd /nix/store/l3z53v8k0d63f2a5njwdf1hvd0fb8g0q-overseerr-1.34.0/lib/node_modules/overseerr/node_modules/bcrypt
gyp ERR! node -v v22.17.0
gyp ERR! node-gyp -v v11.2.0
gyp ERR! not ok
[error] build error
[error] stack Error: Failed to execute '/nix/store/gaq6v57mm40g1974hyg1vvxgzxqh16af-nodejs-22.17.0/bin/node /nix/store/pvf41frhxz7ng588nx6dj9pckw4zckzr-node-gyp-11.2.0/lib/node_modules/node-gyp/bin/node-gyp.js configure --build-from-source --nodedir=/nix/store/gaq6v57mm40g1974hyg1vvxgzxqh16af-nodejs-22.17.0 --prefer-offline --module=/nix/store/l3z53v8k0d63f2a5njwdf1hvd0fb8g0q-overseerr-1.34.0/lib/node_modules/overseerr/node_modules/bcrypt/lib/binding/napi-v3/bcrypt_lib.node --module_name=bcrypt_lib --module_path=/nix/store/l3z53v8k0d63f2a5njwdf1hvd0fb8g0q-overseerr-1.34.0/lib/node_modules/overseerr/node_modules/bcrypt/lib/binding/napi-v3 --napi_version=10 --node_abi_napi=napi --napi_build_version=3 --node_napi_label=napi-v3 --nodedir=/nix/store/gaq6v57mm40g1974hyg1vvxgzxqh16af-nodejs-22.17.0' (1)
    at ChildProcess.<anonymous> (/nix/store/ifamc8cdv0kcafvlv06b7cnj7np6rfia-node-pre-gyp-2.0.1/lib/node_modules/@mapbox/node-pre-gyp/lib/util/compile.js:89:23)
    at ChildProcess.emit (node:events:518:28)
    at maybeClose (node:internal/child_process:1101:16)
    at ChildProcess._handle.onexit (node:internal/child_process:304:5)
[error] System Darwin 23.6.0
[error] command "/nix/store/gaq6v57mm40g1974hyg1vvxgzxqh16af-nodejs-22.17.0/bin/node" "/nix/store/ifamc8cdv0kcafvlv06b7cnj7np6rfia-node-pre-gyp-2.0.1/lib/node_modules/@mapbox/node-pre-gyp/bin/node-pre-gyp" "rebuild" "--build-from-source" "--nodedir=/nix/store/gaq6v57mm40g1974hyg1vvxgzxqh16af-nodejs-22.17.0" "--prefer-offline"
[error] cwd /nix/store/l3z53v8k0d63f2a5njwdf1hvd0fb8g0q-overseerr-1.34.0/lib/node_modules/overseerr/node_modules/bcrypt
[error] node -v v22.17.0
[error] node-pre-gyp -v v2.0.1
[error] not ok
Failed to execute '/nix/store/gaq6v57mm40g1974hyg1vvxgzxqh16af-nodejs-22.17.0/bin/node /nix/store/pvf41frhxz7ng588nx6dj9pckw4zckzr-node-gyp-11.2.0/lib/node_modules/node-gyp/bin/node-gyp.js configure --build-from-source --nodedir=/nix/store/gaq6v57mm40g1974hyg1vvxgzxqh16af-nodejs-22.17.0 --prefer-offline --module=/nix/store/l3z53v8k0d63f2a5njwdf1hvd0fb8g0q-overseerr-1.34.0/lib/node_modules/overseerr/node_modules/bcrypt/lib/binding/napi-v3/bcrypt_lib.node --module_name=bcrypt_lib --module_path=/nix/store/l3z53v8k0d63f2a5njwdf1hvd0fb8g0q-overseerr-1.34.0/lib/node_modules/overseerr/node_modules/bcrypt/lib/binding/napi-v3 --napi_version=10 --node_abi_napi=napi --napi_build_version=3 --node_napi_label=napi-v3 --nodedir=/nix/store/gaq6v57mm40g1974hyg1vvxgzxqh16af-nodejs-22.17.0' (1)</pre>
