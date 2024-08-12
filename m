From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/incus: add incus-only vm and container images
Date: Mon, 12 Aug 2024 02:14:45 +0000
Message-ID: <333730.c2283008815@nixpkgs.nixlore.dev>
In-Reply-To: <333730@nixpkgs.nixlore.dev>
References: <333730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333730#issuecomment-2283008815
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aarch64-linux

nix-build -A incus-lts.passthru.tests -A incus.passthru.tests -A lxd.passthru.tests --keep-going --max-jobs 2 --argstr system aarch64-linux

/nix/store/gb3krmpvbvfdbqdcswh7rvwzcl6dxxr8-vm-test-run-container-legacy-init
/nix/store/h3c98f576pjqfb6yh6z3sbzfwz18aza5-vm-test-run-container-systemd-init
/nix/store/ha2jz5fznn613niqw734s4d0yzarxmd1-vm-test-run-incusd-options
/nix/store/5n6jchg4rvbc9x36pb7zcp09xgz2ix59-vm-test-run-lxd-to-incus
/nix/store/j8abdgqd1g1np8kbgnk5zlcwjxyg5k53-vm-test-run-incus-openvswitch
/nix/store/7wqjx7kq12zq6jlzwgddklgsq16av6dn-vm-test-run-incus-socket-activated
/nix/store/b43qbkql9ams8hvdqjhddmjhaakwdz3x-vm-test-run-incus-storage
/nix/store/p4q4yyrrdcg4y6706x6g68x91mv9jn55-vm-test-run-incus-ui
/nix/store/qgbx1fx6skg7xxzrjr7jvh36450z294x-vm-test-run-container-legacy-init
/nix/store/kcbp60ldsqr49c3jfnzxzwwv1fiv6wpj-vm-test-run-container-systemd-init
/nix/store/f5zin2qkdwq0vq9vw98xp98ssb8v26bi-vm-test-run-incusd-options
/nix/store/7874gjzlb2p4z1hd58z635x2gv06d6iw-vm-test-run-lxd-to-incus
/nix/store/56kd7s0q5qfv6hpdjwdqm2wcldib1m3j-vm-test-run-incus-openvswitch
/nix/store/rhgqzmyqikwcgsyk1kq2qf36wwmjnvr8-vm-test-run-incus-socket-activated
/nix/store/d80ja2znavbgbip1afygiwk4pr44jggs-vm-test-run-incus-storage
/nix/store/l682dwlkpr3iwvfgzmdamkp9g7mbg2qc-vm-test-run-incus-ui
/nix/store/wi0kv08qrm8svh4313k90s17nbknbkmh-vm-test-run-lxd-container
/nix/store/q6nh0q9ji0pqid3kzpdb9bywppwfbx9d-vm-test-run-lxd-nftables
/nix/store/dd97zxgycq4ykhf69ck21bxgkj4ycl2i-vm-test-run-lxd-preseed
/nix/store/38srcbcc1p0jb7mwkmbq27h43b8b5qfz-vm-test-run-lxd-ui
/nix/store/7874gjzlb2p4z1hd58z635x2gv06d6iw-vm-test-run-lxd-to-incus
