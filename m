From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] incus: 6.7.0 -> 6.8.0
Date: Sat, 14 Dec 2024 03:26:42 +0000
Message-ID: <365051.c2542715941@nixpkgs.nixlore.dev>
In-Reply-To: <365051@nixpkgs.nixlore.dev>
References: <365051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365051#issuecomment-2542715941
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I need to refactor these tests. They're too flaky.

x86
/nix/store/1ln4y17gl37r5ywhcrq99jjckxrvqpqp-vm-test-run-container-legacy-init
/nix/store/rh61i1fcivb03scjw7my0x0zf44vm26y-vm-test-run-container-systemd-init
/nix/store/3hbbp53fvbaf5w5zmc4yzq0j6xil48ya-vm-test-run-incusd-options
/nix/store/pfyjc1qi38cnjna40f85h9np9llxh26g-vm-test-run-lxd-to-incus
/nix/store/v1r5qn3cbb9198d7xpcizc5ic3a9vrgv-vm-test-run-incus-openvswitch
/nix/store/rq5pfi8blj1gq8pk3g5phkpcfx6xf5sn-vm-test-run-incus-socket-activated
/nix/store/c5rsa85mr5s0p0wi2dibw790z4bjb0yf-vm-test-run-incus-storage
/nix/store/j2j1fr56vkx9k6nzxx1v4sb0f2b8igqr-vm-test-run-incus-ui
/nix/store/r7ppqv7ywsw2llcq2dxyz2hcp35l7pvq-vm-test-run-incus-virtual-machine
