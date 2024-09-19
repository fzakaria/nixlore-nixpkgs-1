From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lxc/incus LTS upgrades: 6.0.1 -> 6.0.2
Date: Thu, 19 Sep 2024 16:06:57 +0000
Message-ID: <343058.c2361432873@nixpkgs.nixlore.dev>
In-Reply-To: <343058@nixpkgs.nixlore.dev>
References: <343058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343058#issuecomment-2361432873
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

x86
```
❯ nix-build -A incus-lts.passthru.tests -A incus.passthru.tests
/nix/store/3dj5y3a97lzkk1kmzqi9v7q8kvhylbya-vm-test-run-container-legacy-init
/nix/store/z0nrcclszqk9cpjb7aad1bclwh6gpcj2-vm-test-run-container-systemd-init
/nix/store/ww5112ymsy20ajrfyj3c0cy1szfdam5z-vm-test-run-incusd-options
/nix/store/gb45mnansd07vjg20519c8lfj7pr158x-vm-test-run-lxd-to-incus
/nix/store/7xklfvr7p9hrxm630wdj9563bfvhrjwb-vm-test-run-incus-openvswitch
/nix/store/19pi9ycca416dznphghh6b9azzsp8a1z-vm-test-run-incus-socket-activated
/nix/store/www20axn0kjs319psqw9gf8vaadalddv-vm-test-run-incus-storage
/nix/store/vmf7m47fr0m9xyqskpmnsqj5ddwwcykm-vm-test-run-incus-ui
/nix/store/98afg29c3683rf33hg0qs5nhrcvh3gnb-vm-test-run-incus-virtual-machine
/nix/store/by8iamdlqs9kzjj06yri9ka57gbiv33x-vm-test-run-container-legacy-init
/nix/store/sdjk8zhihxm52hqnfmwxj83zdxknf7i0-vm-test-run-container-systemd-init
/nix/store/bygnh3573kqa8aiiw0mdmpjgvy38rya2-vm-test-run-incusd-options
/nix/store/fkih1bbmnqvza1mz3d02d92y0bb86rrn-vm-test-run-lxd-to-incus
/nix/store/8wy7b7ndc97fxpqhvjvm35yh4ijkk7fh-vm-test-run-incus-openvswitch
/nix/store/iha5ihpwhx4z3wpjgz5arf6zyxidfl5p-vm-test-run-incus-socket-activated
/nix/store/rvqfwi3sn50wvqx9n1qbwl1gyrazzjbf-vm-test-run-incus-storage
/nix/store/3nxf0s19aqvagrdhb8yhp18dvp4gx5v4-vm-test-run-incus-ui
/nix/store/7qx224310gybjhdk8xayp5m4zlp4fj00-vm-test-run-incus-virtual-machine

```
