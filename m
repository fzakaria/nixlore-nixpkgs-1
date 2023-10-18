From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dublin-traceroute: init at 2023.04.12
Date: Wed, 18 Oct 2023 02:37:00 +0000
Message-ID: <261704.rc1363041570@nixpkgs.nixlore.dev>
In-Reply-To: <261704.r1683800761@nixpkgs.nixlore.dev>
References: <261704@nixpkgs.nixlore.dev> <261704.r1683800761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261704#discussion_r1363041570
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/dublin-traceroute/default.nix b/pkgs/tools/networking/dublin-traceroute/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +, cmake
> +, pkg-config
> +, jsoncpp
> +, libtins
> +, libpcap
> +, openssl
> +, nixosTests
> +}:

These have a guideline about order they should follow (last point): https://nixos.org/manual/nixpkgs/stable/#sec-syntax
