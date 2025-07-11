From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydra: 0-unstable-2025-06-15 -> 0-unstable-2025-06-24
Date: Fri, 11 Jul 2025 18:35:17 +0000
Message-ID: <420835.c3063332730@nixpkgs.nixlore.dev>
In-Reply-To: <420835@nixpkgs.nixlore.dev>
References: <420835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420835#issuecomment-3063332730
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 420835 --package hydra.tests`
Commit: `8d03df2558675240fe3d7ea148c0b437e9446b05`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- hydra.tests.hydra

---
### `aarch64-linux`

  :x: 1 package failed to build:

- hydra.tests.hydra

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- hydra.tests.hydra

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- hydra.tests.hydra

---

Error logs: `aarch64-linux`

hydra.tests.hydra
<pre>machine # [   29.057482] hydra-queue-runner[1207]: loading build 1 (trivial:trivial:trivial)
machine # [   29.059986] nix-daemon[1387]: accepted connection from pid 1207, user hydra-queue-runner (trusted)
machine # [   29.079672] hydra-queue-runner[1207]: performing step ‘/nix/store/i1c9y9dl4y51klsnfm2q30n2h6c1zwdi-trivial.drv’ 1 times on ‘ssh://localhost’ (needed by build 1 and 0 others)
machine # [   29.150161] hydra-evaluator[1283]: evaluation of jobset ‘trivial:trivial (jobset#1)’ succeeded
machine # [   29.185852] hydra-queue-runner[1207]: copying 0 paths...
machine # [   29.192050] nix-daemon[1387]: accepted connection from pid 1403, user hydra-queue-runner (trusted)
machine # [   29.254678] hydra-queue-runner[1207]: fetching NAR contents of '/nix/store/snl4m92lqyvfxzbl27axhq767d8vg2l3-trivial'...
machine # [   29.264501] hydra-queue-runner[1207]: marking build 1 as succeeded
machine # [   29.268403] hydra-notify[1206]: compressing '/var/lib/hydra/build-logs/i1/c9y9dl4y51klsnfm2q30n2h6c1zwdi-trivial.drv' with bzip2...
machine # [   29.660700] nix-daemon[1387]: accepted connection from pid 1335, user hydra-www
machine: (finished: waiting for success: curl -L -s http://localhost:3000/build/1 -H "Accept: application/json" |  jq .buildstatus | xargs test 0 -eq, in 3.86 seconds)
machine: waiting for success: journalctl -eu hydra-notify.service -o cat | grep -q "sending mail notification to hydra@localhost"
machine # [   35.808862] hydra-evaluator[1283]: received jobset event
machine # [   39.079188] hydra-queue-runner[1207]: checking the queue for builds...
machine # [   45.238546] hydra-send-stats[1519]: warning: unknown setting 'allowed-users'
machine # [   45.239693] hydra-send-stats[1519]: warning: unknown setting 'trusted-users'
machine # [   45.816675] hydra-evaluator[1283]: received jobset event
machine # [   49.093168] hydra-queue-runner[1207]: checking the queue for builds...
machine # [   55.828601] hydra-evaluator[1283]: received jobset event
machine # [   59.104623] hydra-queue-runner[1207]: checking the queue for builds...</pre>

---

aarch64-linux tests fail. Expected or not?
