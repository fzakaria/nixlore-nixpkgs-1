From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: Add patch to fix CVE-2025-52555
Date: Fri, 27 Jun 2025 00:46:35 +0000
Message-ID: <420380.c3010897857@nixpkgs.nixlore.dev>
In-Reply-To: <420380@nixpkgs.nixlore.dev>
References: <420380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420380#issuecomment-3010897857
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I scheduled this on my machines:

```sh
nix-store -r   /nix/store/b48s42jnygpni8yidlhz5syjsfdnkl7f-vm-test-run-basic-single-node-ceph-cluster-bluestore.drv /nix/store/i3crr4n7908d4pp7nqcxjs8lfx5azv9h-vm-test-run-basic-multi-node-ceph-cluster.drv /nix/store/ycw5d46mrgmxgz76vivnax9l49harw5z-vm-test-run-basic-single-node-ceph-cluster-bluestore-dmcrypt.drv && gh issue comment 'https://github.com/NixOS/nixpkgs/pull/420380' --body "Automatic comment: Build and tests succeeded for nixos-unstable on my machine."
```

If the message gets posted, ready to merge from my side.

I queued 2 more such automatic messages for the backports for 24.11 and 25.05; if they get posted, you can also immediately merge the automatic backports that will be created from the labels I attached.
