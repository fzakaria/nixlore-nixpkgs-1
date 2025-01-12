From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hcdiag: init at 0.5.5
Date: Sun, 12 Jan 2025 16:49:23 +0000
Message-ID: <371689.rc1912490900@nixpkgs.nixlore.dev>
In-Reply-To: <371689.patch.fe075cbcc161@nixpkgs.nixlore.dev>
References: <371689@nixpkgs.nixlore.dev> <371689.patch.fe075cbcc161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371689#discussion_r1912490900
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hc/hcdiag/package.nix b/pkgs/by-name/hc/hcdiag/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  meta = {
> +    description = "Collects and bundles product and platform diagnostics supporting Consul, Nomad, TFE, and Vault.";
> +    homepage = "https://github.com/hashicorp/hcdiag";
> +    changelog = "https://github.com/hashicorp/hcdiag/raw/v${version}/CHANGELOG.md";
> +    license = lib.licenses.mpl20;
> +    platforms = lib.platforms.unix;
> +    maintainers = with lib.maintainers; [ ethancedwards8 ];
> +  };

Maybe add `meta.mainPackage`.
