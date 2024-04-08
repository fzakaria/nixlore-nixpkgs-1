From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo,clippy,rustc,rustfmt: 1.76.0 -> 1.77.1
Date: Mon, 08 Apr 2024 16:34:14 +0000
Message-ID: <298340.rc1556124275@nixpkgs.nixlore.dev>
In-Reply-To: <298340.rc1554625147@nixpkgs.nixlore.dev>
References: <298340@nixpkgs.nixlore.dev> <298340.rc1554625147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298340#discussion_r1556124275
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/patches.nix b/pkgs/os-specific/linux/kernel/patches.nix
> @@ -88,4 +88,18 @@
> [...]
> +    patch = fetchurl {
> +      name = "rust-1.77.patch";
> +      url = "https://lore.kernel.org/rust-for-linux/20240217002717.57507-1-ojeda@kernel.org/raw";
> +      hash = "sha256-0KW9nHpJeMSDssCPXWZbrN8kxq5bA434t+XuPfwslUc=";
> +    };
> +  };
> +
> +  rust_1_77-6_9 = {

Indeed.  Maybe now there is though, I'll check.
