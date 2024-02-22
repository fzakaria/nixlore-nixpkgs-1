From: "pimvanpelt" <pimvanpelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Rudimentary support of VPP
Date: Thu, 22 Feb 2024 09:56:39 +0000
Message-ID: <290529.rc1498974327@nixpkgs.nixlore.dev>
In-Reply-To: <290529.patch.e896fe9c5635@nixpkgs.nixlore.dev>
References: <290529@nixpkgs.nixlore.dev> <290529.patch.e896fe9c5635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290529#discussion_r1498974327
X-GitHub-Login: pimvanpelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vp/vpp/package.nix b/pkgs/by-name/vp/vpp/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +  buildInputs = [
> +    openssl
> +    subunit
> +    dpdk
> +    rdma-core
> +    mbedtls_2
> +    check
> +    libnl

What is the version of libnl? The Linux Control Plane wants >=3.7.0 for certain operations (like inter-family nexthop, and all MPLS).
