From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/firezone: init module and packages
Date: Tue, 18 Feb 2025 01:56:03 +0000
Message-ID: <374647.rc1958956944@nixpkgs.nixlore.dev>
In-Reply-To: <374647.rc1958745337@nixpkgs.nixlore.dev>
References: <374647@nixpkgs.nixlore.dev> <374647.rc1958745337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374647#discussion_r1958956944
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firezone-gateway/package.nix b/pkgs/by-name/fi/firezone-gateway/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  };
> +
> +  useFetchCargoVendor = true;
> +  cargoHash = "sha256-5L8jhT4qoF6gkSW0TD+fe114Kl/BZvVaFA5UoqQWudc=";
> +  sourceRoot = "${src.name}/rust";
> +  buildAndTestSubdir = "gateway";
> +
> +  # Required to remove profiling arguments which conflict with this builder

Sure, the main issue here is that I wasn't able to quickly figure out why the builder doesn't like it. Should have another look at it.
