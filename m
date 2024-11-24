From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-24.11] incus: 6.6.0 -> 6.7.0
Date: Sun, 24 Nov 2024 04:14:01 +0000
Message-ID: <358581.c2495793974@nixpkgs.nixlore.dev>
In-Reply-To: <358581@nixpkgs.nixlore.dev>
References: <358581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358581#issuecomment-2495793974
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
❯ nom-build -A incus.passthru.tests --argstr system aarch64-linux
Finished at 23:12:55 after 1m10s
/nix/store/82511xz567xa40z0ga040qyip52j4k2f-vm-test-run-container-legacy-init
/nix/store/7hmsmjx1gar26n4i9va7a1z7jx7h1bcz-vm-test-run-container-systemd-init
/nix/store/z6slns2i743kx5zxqi9mlyz0ib9gvm14-vm-test-run-incusd-options
/nix/store/8g6384bx64pa1d4pan1i7awwbgk179b3-vm-test-run-lxd-to-incus
/nix/store/2wh6xcclab2m4qsqpcdqrjvja7c91p10-vm-test-run-incus-openvswitch
/nix/store/zsvk6wy6p9anfx509jx2bkmnj5ib0y8d-vm-test-run-incus-socket-activated
/nix/store/xv4zbvdzcmpmpy7n35r3aspr96hx5q5s-vm-test-run-incus-storage
/nix/store/ana1lykkml9yyqifga9janvqkkkw26nc-vm-test-run-incus-ui

❯ nom-build -A incus.passthru.tests
Finished at 23:13:31 after 1m29s
/nix/store/2r1bpqxfcd451c98i7lbcf2ajifxcxyk-vm-test-run-container-legacy-init
/nix/store/wj4xa65mvblwiwk0q9xxyjmx253pvkwz-vm-test-run-container-systemd-init
/nix/store/fc6pw82fn9b90d20gjd5grbp999swwx6-vm-test-run-incusd-options
/nix/store/bgkh1c6c59klfz3569b8kfjwxnpyfmbh-vm-test-run-lxd-to-incus
/nix/store/hdwnc1qkihndq16i6c19i18q1k3w80si-vm-test-run-incus-openvswitch
/nix/store/x0lszhkcr18gjhc0kj9iip4ap3l1cmjh-vm-test-run-incus-socket-activated
/nix/store/c39hwrhn0rrdqi8lh4ag093lq14x5q1d-vm-test-run-incus-storage
/nix/store/khrm4l738pqy162pab9mjrs0yiybjkqd-vm-test-run-incus-ui
/nix/store/bhd8ysifnw5pp6wm0pq7s21zaw1dr4xw-vm-test-run-incus-virtual-machine
```
