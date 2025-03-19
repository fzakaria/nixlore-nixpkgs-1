From: "Aetherall" <Aetherall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Wed, 19 Mar 2025 20:23:41 +0000
Message-ID: <367695.rc2004237188@nixpkgs.nixlore.dev>
In-Reply-To: <367695.patch.22f36c62ba3c@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev> <367695.patch.22f36c62ba3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#discussion_r2004237188
X-GitHub-Login: Aetherall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/composable_kernel/base.nix b/pkgs/development/rocm-modules/6/composable_kernel/base.nix
> @@ -0,0 +1,169 @@
> [...]
> +      "gfx906"
> +      "gfx908"
> +      "gfx90a"
> +      "gfx942"
> +      "gfx1030"
> +      "gfx1100"
> +      "gfx1101"
> +      "gfx1102"

Should `gfx1200` and `gfx1201` be there too ? ( RX 9xxx (XT) )
I can detect `gfx1201` with rocminfo from this PR.
Not luck having ollama detect it though.

Thanks for the awesome work !!
