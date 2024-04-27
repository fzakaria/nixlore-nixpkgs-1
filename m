From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/incus: add support for soft daemon restarts
Date: Sat, 27 Apr 2024 13:02:30 +0000
Message-ID: <307039.c2080607852@nixpkgs.nixlore.dev>
In-Reply-To: <307039@nixpkgs.nixlore.dev>
References: <307039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307039#issuecomment-2080607852
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm unable to reproduce the test failures locally, which is :/ . The below skips the openvswitch test since I didn't want to rebase again and it should be unaffected as it was not touched here.

x86_64
```
/nix/store/qg0hwpwi3iy6q74r4l1h1qh81dhnlrg6-vm-test-run-container-legacy-init
/nix/store/4l3756karl67qr8g7qb5gw7xljgl087q-vm-test-run-container-systemd-init
/nix/store/avcq0cbvcpfy7n51zp6hxd9qrlby16mg-vm-test-run-incusd-options
/nix/store/yjb2a7fifjzhzijb2qlgr8d5nkl86bmp-vm-test-run-lxd-to-incus
/nix/store/xg0apq93sffb9b46is46830yhwcrlmxa-vm-test-run-incus-socket-activated
/nix/store/b3qjrkk2xslnblf6a71shxw8mzkmqc2p-vm-test-run-incus-storage
/nix/store/bgjy7bpf11z97wyb51g5rxrnbhhbq13w-vm-test-run-incus-ui
/nix/store/aaizw0abaw466mmh57r5js0z2g5l57ml-vm-test-run-incus-virtual-machine
```

aarch64
```
/nix/store/9ybf6aa79xwfqma8kn9m6yasgshkdxqa-vm-test-run-container-legacy-init
/nix/store/la495jvcswa9ckzg54k2z8zi7lfshbil-vm-test-run-container-systemd-init
/nix/store/8q21g6mzsrq84zmb0mss93jyy70azb30-vm-test-run-incusd-options
/nix/store/v1vxapxnxp81c8gxhbirz7r5fksxgpfg-vm-test-run-lxd-to-incus
/nix/store/9fagj0c0kysk0q1sw3h5gambk0g0iyzs-vm-test-run-incus-socket-activated
/nix/store/ypjjbcx43f2ccr0if4qysnpbi24rn93g-vm-test-run-incus-storage
/nix/store/11lmaw0zl1xq0w79d1myadcb2qj72kcc-vm-test-run-incus-ui
```
