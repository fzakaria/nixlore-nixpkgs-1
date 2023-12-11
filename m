From: "NukaDuka" <NukaDuka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: use absolute binary paths instead of relative paths
Date: Mon, 11 Dec 2023 05:45:02 +0000
Message-ID: <270444.rc1421964596@nixpkgs.nixlore.dev>
In-Reply-To: <270444.rc1420569649@nixpkgs.nixlore.dev>
References: <270444@nixpkgs.nixlore.dev> <270444.rc1420569649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270444#discussion_r1421964596
X-GitHub-Login: NukaDuka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ceph-single-node.nix b/nixos/tests/ceph-single-node.nix
> @@ -181,17 +181,6 @@ let
>      monA.wait_until_succeeds("ceph osd stat | grep -e '3 osds: 3 up[^,]*, 3 in'")
>      monA.wait_until_succeeds("ceph -s | grep 'mgr: ${cfg.monA.name}(active,'")
>      monA.wait_until_succeeds("ceph -s | grep 'HEALTH_OK'")
> -
> -    # Enable the dashboard and recheck health

That makes sense. Fixed
