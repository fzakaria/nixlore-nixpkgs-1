From: "Aetherall" <Aetherall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Thu, 20 Mar 2025 21:01:32 +0000
Message-ID: <367695.rc2006448981@nixpkgs.nixlore.dev>
In-Reply-To: <367695.rc2004237188@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev> <367695.rc2004237188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#discussion_r2006448981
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

Here is the ROCm PR with the addition of gfx120(1|0) for refence :)
https://github.com/ROCm/ROCm/pull/4162/files#diff-1008abbfd7af74f71debc6959e6b4763ad7ed29c73402dc86e6513893a73c407
