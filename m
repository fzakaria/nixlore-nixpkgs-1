From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] netcap: init at 0.6.11
Date: Fri, 13 Jun 2025 16:55:08 +0000
Message-ID: <414553.c2970961921@nixpkgs.nixlore.dev>
In-Reply-To: <414553@nixpkgs.nixlore.dev>
References: <414553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414553#issuecomment-2970961921
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 414553`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/15639338939

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-414553-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/6v7bbsb6bb4m2bigm3j140m3xzlr3da0-libflowmanager-3.0.0-3 \
  /nix/store/i47kswk8nsm6l3j2n5rxq805x1glifdg-libprotoident-2.0.15-2 \
  /nix/store/gagwk3xwf7l9s52g9fdh25m96pr55kra-libtrace-4.0.28-1 \
  /nix/store/bngpx33cazc1phhvcnsx55m5nw313r24-netcap-0.6.11 \
  /nix/store/5msr45hka6qpz4cmki0bqp9s93iqaaqc-netcap-0.6.11 \
  /nix/store/j0grx45n0w9rwj4h0ff8m6qd40rbk8p5-wandio-4.2.6-1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-414553-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/3l2mcnqndl51kyhbxxd964lq1lfmaj0h-libflowmanager-3.0.0-3 \
  /nix/store/ybbhd1vvglc7g3w2gbv7d92kz9y8s3nx-libprotoident-2.0.15-2 \
  /nix/store/wq207kb68ybxnazfr61lfmky0mci1ngx-libtrace-4.0.28-1 \
  /nix/store/1rb5ws12wca0f3zrkf3l7r8jv6kfw57k-netcap-0.6.11 \
  /nix/store/6krrmw66xhd5430x6l0f1lms5vzgmllh-netcap-0.6.11 \
  /nix/store/9n4cy10rh5nh4fccddrimg2irlxvx14g-wandio-4.2.6-1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-414553-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/53xzcg88fv0a6r5kdkdzzv067rc610jg-libflowmanager-3.0.0-3 \
  /nix/store/1fnzml42zz3wcb5jxj5h1zyrygzx25mf-libprotoident-2.0.15-2 \
  /nix/store/ka70ppz1r05ff4sr5d50g7wdhgayymzg-libtrace-4.0.28-1 \
  /nix/store/mcbyydrwzribwl8n7j3wcryfjn97bdw0-netcap-0.6.11 \
  /nix/store/q7ybrid2929lqrkj9m96v0ankk35acv3-netcap-0.6.11 \
  /nix/store/ldgy3sysc1xkq7fmii5d0f2xc7frpmd4-wandio-4.2.6-1
```
---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 6 packages built:

- libflowmanager
- libprotoident
- libtrace
- netcap
- netcap-nodpi
- wandio

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 6 packages built:

- libflowmanager
- libprotoident
- libtrace
- netcap
- netcap-nodpi
- wandio

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 6 packages built:

- libflowmanager
- libprotoident
- libtrace
- netcap
- netcap-nodpi
- wandio

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 6 packages built:

- libflowmanager
- libprotoident
- libtrace
- netcap
- netcap-nodpi
- wandio
