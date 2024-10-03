From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] incus: 6.5.0 -> 6.6.0
Date: Thu, 03 Oct 2024 17:09:29 +0000
Message-ID: <346210.c2391916964@nixpkgs.nixlore.dev>
In-Reply-To: <346210@nixpkgs.nixlore.dev>
References: <346210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346210#issuecomment-2391916964
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test fails (maybe only on my side).

```
       > (finished: must succeed: incus admin init --minimal, in 1.97 seconds)
       > subtest: Container image can be imported
       > machine: must succeed: incus image import /nix/store/9740vmwys36c9i9nw1sk9qv24gzw0l0c-tarball/tarball/nixos-system-x86_64-linux.tar.xz /nix/store/9xnkfwani933jgjyfrf9gicp0715jzjs-nixos-lxc-image-x86_64-linux/nixos-lxc-image-x86_64-linux.squashfs --alias nixos
       > machine # Error: read unix @->/var/lib/incus/unix.socket: i/o timeout
       >
       > Test "Container image can be imported" failed with error: "command `incus image import /nix/store/9740vmwys36c9i9nw1sk9qv24gzw0l0c-tarball/tarball/nixos-system-x86_64-linux.tar.xz /nix/store/9xnkfwani933jgjyfrf9gicp0715jzjs-nixos-lxc-image-x86_64-linux/nixos-lxc-image-x86_64-linux.squashfs --alias nixos` failed (exit code 1)"
       > cleanup
       > kill machine (pid 10)
       > qemu-kvm: terminating on signal 15 from pid 7 (/nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/bin/python3.12)
       > (finished: cleanup, in 11.55 seconds)
       > kill vlan (pid 8)
       For full logs, run 'nix log /nix/store/ba50k8wjalh771747lnhbf6z8x334bna-vm-test-run-container-legacy-init.drv'.
```
