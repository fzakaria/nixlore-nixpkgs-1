From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests/ceph: bluestore, dmcrypt, and IPv6 test
Date: Sat, 31 Aug 2024 11:08:19 +0000
Message-ID: <336580.rc1739698725@nixpkgs.nixlore.dev>
In-Reply-To: <336580.patch.29132f9bb4e7@nixpkgs.nixlore.dev>
References: <336580@nixpkgs.nixlore.dev> <336580.patch.29132f9bb4e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336580#discussion_r1739698725
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -188,6 +188,7 @@ in {
>    ceph-multi-node = handleTestOn [ "aarch64-linux" "x86_64-linux" ] ./ceph-multi-node.nix {};
>    ceph-single-node = handleTestOn [ "aarch64-linux" "x86_64-linux" ] ./ceph-single-node.nix {};
>    ceph-single-node-bluestore = handleTestOn [ "aarch64-linux" "x86_64-linux" ] ./ceph-single-node-bluestore.nix {};
> +  ceph-single-node-bluestore-dmcrypt = handleTestOn [ "aarch64-linux" "x86_64-linux" ] ./ceph-single-node-bluestore-dmcrypt.nix {};

Also needs to be added to the lists of tests in `ceph/default.nix`.
