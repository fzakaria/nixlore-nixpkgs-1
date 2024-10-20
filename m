From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {equicord, equibop}: init
Date: Sun, 20 Oct 2024 21:57:14 +0000
Message-ID: <349863.rc1807951649@nixpkgs.nixlore.dev>
In-Reply-To: <349863.patch.50d67ba2689f@nixpkgs.nixlore.dev>
References: <349863@nixpkgs.nixlore.dev> <349863.patch.50d67ba2689f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349863#discussion_r1807951649
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/eq/equibop/package.nix b/pkgs/by-name/eq/equibop/package.nix
> @@ -0,0 +1,154 @@
> [...]
> +  pnpmDeps = pnpm_9.fetchDeps {
> +    inherit (finalAttrs)
> +      pname
> +      version
> +      src
> +      patches
> +      ;
> +    hash = "sha256-2YUlkclcaZNNH12Vtp6srLgxLwXd6s2QxcoB73cIrWc=";

Please rebase and regenerate hashes.

See https://github.com/NixOS/nixpkgs/pull/349093#issuecomment-2421873637
