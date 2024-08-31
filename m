From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests/ceph: bluestore, dmcrypt, and IPv6 test
Date: Sat, 31 Aug 2024 11:08:58 +0000
Message-ID: <336580.rc1739698796@nixpkgs.nixlore.dev>
In-Reply-To: <336580.patch.29132f9bb4e7@nixpkgs.nixlore.dev>
References: <336580@nixpkgs.nixlore.dev> <336580.patch.29132f9bb4e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336580#discussion_r1739698796
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ceph-single-node-bluestore-dmcrypt.nix b/nixos/tests/ceph-single-node-bluestore-dmcrypt.nix
> @@ -0,0 +1,270 @@
> [...]
> +      "2" = "c90de6c7-86c6-41da-9694-e794096dfc5c";
> +    };
> +
> +  in
> +  {
> +    name = "basic-single-node-ceph-cluster-bluestore-dmcrypt";
> +    meta = with pkgs.lib.maintainers; {
> +      maintainers = [ nh2 ];

I'll add you @benaryorg here as well since I'm not using dmcrypt in Ceph myself.
