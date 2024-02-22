From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Rudimentary support of VPP
Date: Thu, 22 Feb 2024 14:08:52 +0000
Message-ID: <290529.rc1499305112@nixpkgs.nixlore.dev>
In-Reply-To: <290529.rc1498974327@nixpkgs.nixlore.dev>
References: <290529@nixpkgs.nixlore.dev> <290529.rc1498974327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290529#discussion_r1499305112
X-GitHub-Login: RaitoBezarius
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

3.7.0, we usually have latest released versions, but I can hard assert on the libnl version to offer warnings to users.
