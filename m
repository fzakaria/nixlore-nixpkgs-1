From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] incus: fix OVMF path backward compatibility
Date: Sat, 20 Jul 2024 14:22:22 +0000
Message-ID: <328665.c2241167083@nixpkgs.nixlore.dev>
In-Reply-To: <328665@nixpkgs.nixlore.dev>
References: <328665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328665#issuecomment-2241167083
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

x86
```
❯ nix-build -A incus-lts.passthru.tests -A incus.passthru.tests
/nix/store/pii4mw1s2inj18nj4h5s9r3sjnxrj4cn-vm-test-run-container-legacy-init
/nix/store/5aqwwjxlz05xr9an8a0nj5xk9p2nlzad-vm-test-run-container-systemd-init
/nix/store/rqki3zqfq5qyjavkrq6imxgj23vkpv25-vm-test-run-incusd-options
/nix/store/zv9m3kc6bpsqb2mbaqsi37n4xkisxsxf-vm-test-run-lxd-to-incus
/nix/store/msxaaj42dnir8w8qwa74i0ddd25brjf7-vm-test-run-incus-openvswitch
/nix/store/nhll9fdd5gmjs7nnrfbzs806dzlh7d7d-vm-test-run-incus-socket-activated
/nix/store/6mg97kx1mw5qwifjzmfmz565iqcqp5ii-vm-test-run-incus-storage
/nix/store/msdx47hnn7rifvpvkf541gi3amx3fl8d-vm-test-run-incus-ui
/nix/store/7z3vfhzw41jblwqdhp5dnl9nfx7blmkc-vm-test-run-incus-virtual-machine
/nix/store/ghby7qd9cq3z30b3dxmyxhq42860swab-vm-test-run-container-legacy-init
/nix/store/p6sf2wrvjdjdhl10zv8wmd7x0h6xfs1b-vm-test-run-container-systemd-init
/nix/store/jzab3ihvaif1cdfhc7p4l3adzfbfw8av-vm-test-run-incusd-options
/nix/store/df08izxcw1wj9zvrr16311djr4gv9m22-vm-test-run-lxd-to-incus
/nix/store/v1k3hqnslzb5zrw7r3dqay7crmf1sqrz-vm-test-run-incus-openvswitch
/nix/store/6kyks1x1skinkrvvxyszzmfmbck64fra-vm-test-run-incus-socket-activated
/nix/store/mkcymb420lrr37df5717j5haxi2yh2qw-vm-test-run-incus-storage
/nix/store/fc27vv005b73vwa2mi00v7bpxrsm6pyc-vm-test-run-incus-ui
/nix/store/sgrsxk5824hlz4li2rvfydgzbdqpm1bp-vm-test-run-incus-virtual-machine
```

aarch64
```
/nix/store/p2i4ca07yz6n8zlq81zyz8p1pdwv8vf8-vm-test-run-container-legacy-init
/nix/store/g87q4vx908s3fm13kzv1x9cvj6k3nx0k-vm-test-run-container-systemd-init
/nix/store/n6kz2mnc0mdpzy6pvzfxmq7q45prpf8j-vm-test-run-incusd-options
/nix/store/sxv5nwng72rb8clzr40iblq2ngx8j9gl-vm-test-run-lxd-to-incus
/nix/store/brr4krg08rl9zx75b8lkivr63408bzb9-vm-test-run-incus-openvswitch
/nix/store/w3b43ngg9rxd7886n0kyfbzqa1wb2nix-vm-test-run-incus-socket-activated
/nix/store/incgd9fd4bgvjifyly9pl599pm1pssfa-vm-test-run-incus-storage
/nix/store/lzvik8pri0fsq0k7c77xihdlyb1f82fv-vm-test-run-incus-ui
/nix/store/wjwibhdi7xrix3qyaqn8hd8x3scsp7sl-vm-test-run-container-legacy-init
/nix/store/ghbsbvz0ml7zy5656dh45ryanqxypbn6-vm-test-run-container-systemd-init
/nix/store/w4i467939dfjxi6wpnzbk1ic5gnsz19l-vm-test-run-incusd-options
/nix/store/ya6ar04438386zh2cwp7cr3bnwwd425q-vm-test-run-lxd-to-incus
/nix/store/wrqca8pyfq27r92ysad3bs7bcv3s32gc-vm-test-run-incus-openvswitch
/nix/store/6jq8cv3hy437hycmb0k2hd5a0idh6rrn-vm-test-run-incus-socket-activated
/nix/store/ci11g3arx4bx04zwfnkmvsmjsx5zdy4p-vm-test-run-incus-storage
/nix/store/0agamxq4h3yhnylqdnrnphqml1wxzw0f-vm-test-run-incus-ui
```
