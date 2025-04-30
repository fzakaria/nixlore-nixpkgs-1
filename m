From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mitmproxy: 11.1.3 -> 12.0.0
Date: Wed, 30 Apr 2025 15:47:46 +0000
Message-ID: <403044.rc2068966459@nixpkgs.nixlore.dev>
In-Reply-To: <403044.patch.f69a189f1ef8@nixpkgs.nixlore.dev>
References: <403044@nixpkgs.nixlore.dev> <403044.patch.f69a189f1ef8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403044#discussion_r2068966459
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mitmproxy-linux/default.nix b/pkgs/development/python-modules/mitmproxy-linux/default.nix
> @@ -49,13 +41,13 @@ buildPythonPackage rec {
> [...]
> +    {
> +      description = "Linux Rust bits in mitmproxy";
> +      homepage = "https://github.com/mitmproxy/mitmproxy_rs/tree/main/mitmproxy-linux";
> +      platforms = lib.platforms.linux;
> +    }
> +    // {
> +      inherit (mitmproxy-rs.meta) changelog license maintainers;
> +    };

I would have reversed the order of the operands.
