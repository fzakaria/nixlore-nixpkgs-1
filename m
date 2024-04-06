From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo,clippy,rustc,rustfmt: 1.76.0 -> 1.77.1
Date: Sat, 06 Apr 2024 15:01:58 +0000
Message-ID: <298340.rc1554625147@nixpkgs.nixlore.dev>
In-Reply-To: <298340.patch.9b12bba04746@nixpkgs.nixlore.dev>
References: <298340@nixpkgs.nixlore.dev> <298340.patch.9b12bba04746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298340#discussion_r1554625147
X-GitHub-Login: Ma27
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

I assume the patch is vendored because there's no stable location yet?
