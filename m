From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-docs: init at 1.4.319
Date: Sat, 05 Jul 2025 10:53:17 +0000
Message-ID: <417895.rc2187095820@nixpkgs.nixlore.dev>
In-Reply-To: <417895.patch.faca6e33a68f@nixpkgs.nixlore.dev>
References: <417895@nixpkgs.nixlore.dev> <417895.patch.faca6e33a68f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417895#discussion_r2187095820
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vu/vulkan-docs/package.nix b/pkgs/by-name/vu/vulkan-docs/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +    python3
> +    python3Packages.pyparsing
> +    he
> +    hexapdf
> +  ];
> +
> +  patches = [
> +    ./add-man3-target.patch

Possible to upstream this?
