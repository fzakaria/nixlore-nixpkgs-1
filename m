From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] incus: 6.6.0 -> 6.7.0
Date: Sat, 23 Nov 2024 22:46:31 +0000
Message-ID: <356230.r2456490580@nixpkgs.nixlore.dev>
In-Reply-To: <356230@nixpkgs.nixlore.dev>
References: <356230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356230#pullrequestreview-2456490580
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

x86
```
❯ nom-build -A incus.passthru.tests -A incus-lts.passthru.tests
/nix/store/9x2pkp9izvrgzlxjnw0way51hgbkzpah-vm-test-run-container-legacy-init
/nix/store/7x5sqdm3xk8c9sw0x41wql57p5dprr0w-vm-test-run-container-systemd-init
/nix/store/mfv9ziqf6bkbk837qgxx7zidrac9f9am-vm-test-run-incusd-options
/nix/store/9ry3qzqxsr96l488ikviax0hs0lwbfpr-vm-test-run-lxd-to-incus
/nix/store/9mlxv8c3lpyclxz27zbki9assxfj7nwz-vm-test-run-incus-openvswitch
/nix/store/arqy253i9z9j5vchp58mfzfswx9h3ccg-vm-test-run-incus-socket-activated
/nix/store/qkgk1va7m1lqfqkxxi032by8xrw4m4hk-vm-test-run-incus-storage
/nix/store/chnkn4a349xqkmlnq0rrmff94gql27af-vm-test-run-incus-ui
/nix/store/njskd2wnl92n72r7f4ncrcc7r5yg3b9d-vm-test-run-incus-virtual-machine
/nix/store/52q0zsyl0jph3n2n7j4lsf4sjhq5jb8f-vm-test-run-container-legacy-init
/nix/store/r448id3ij89pvybaybxy3x95qjv0gn54-vm-test-run-container-systemd-init
/nix/store/20ywj84ilf8w5w3hg29x2gp6s5c0lqs0-vm-test-run-incusd-options
/nix/store/5qdah7bqlg6nlmnx1l6k8fi8j2vwl4gi-vm-test-run-lxd-to-incus
/nix/store/299bdcwv2sj2qwvqi8k9l4ncrpg4kww6-vm-test-run-incus-openvswitch
/nix/store/d3jv75a9pva548gy85h3md01ihvjgzcn-vm-test-run-incus-socket-activated
/nix/store/vajpm7zahsqavyh9yd41vr53lhvdgsf6-vm-test-run-incus-storage
/nix/store/2241aypkybjm6x712idik9wh1ccdqbh0-vm-test-run-incus-ui
/nix/store/h0dilbaykhynmhh39ffrcqn80q735d2d-vm-test-run-incus-virtual-machine
```

aarch64
```
❯ nom-build -A incus.passthru.tests -A incus-lts.passthru.tests --argstr system aarch64-linux
/nix/store/8d96r8ksklr3sm7sx9pqk04s1a4bgbba-vm-test-run-container-legacy-init
/nix/store/ifxfnxa66bn658c9bhgx0rqg629f5xi6-vm-test-run-container-systemd-init
/nix/store/fz6rv4w8gg9g8bili90l3smhwyjv3xav-vm-test-run-incusd-options
/nix/store/qhlydfyrgizzkqicdd3px2xyg5jdmga2-vm-test-run-lxd-to-incus
/nix/store/q6miqd50cb0dbz4z7mciqc1jxsa8mxd9-vm-test-run-incus-openvswitch
/nix/store/apm5a453ygrij6h8679f18zh5az58124-vm-test-run-incus-socket-activated
/nix/store/f5pijb2903hyjjxqwddihdkglpaxmfqa-vm-test-run-incus-storage
/nix/store/1nr0ylplg4lsagxjamhnlas01cqh3inf-vm-test-run-incus-ui
/nix/store/vfwi47p7mbb4zg9bwvh3w0grcsbjb63p-vm-test-run-container-legacy-init
/nix/store/rblyrsg5arhfcqnaw7kk2yw6yy35prbr-vm-test-run-container-systemd-init
/nix/store/xr1dgvxfqmfr0m40fy83227jzfsybjj8-vm-test-run-incusd-options
/nix/store/cranqdr0cyyznzykz3r1x8rhghqcw189-vm-test-run-lxd-to-incus
/nix/store/2h2gsnjv2sj67vrcq6j204h92hc213fv-vm-test-run-incus-openvswitch
/nix/store/v2lqgkcakg2wzmc8r5xlmfl9044cgb3c-vm-test-run-incus-socket-activated
/nix/store/w7df0fx6znnlhmlhnxzcv1yai3rl9w9j-vm-test-run-incus-storage
/nix/store/0s1pz15njjwfd5dyzqhlcpfbxzzvi78l-vm-test-run-incus-ui
```

Reviewed-by: adamcstephens <adamcstephens@users.noreply.github.com>
