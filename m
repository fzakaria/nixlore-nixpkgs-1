From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hcdiag: init at 0.5.5
Date: Sun, 12 Jan 2025 18:20:51 +0000
Message-ID: <371689.rc1912506234@nixpkgs.nixlore.dev>
In-Reply-To: <371689.rc1912498692@nixpkgs.nixlore.dev>
References: <371689@nixpkgs.nixlore.dev> <371689.rc1912498692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371689#discussion_r1912506234
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hc/hcdiag/package.nix b/pkgs/by-name/hc/hcdiag/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  doInstallCheck = true;
> +
> +  passthru = {
> +    updateScript = nix-update-script { };
> +  };
> +
> +  meta = {
> +    description = "Collects and bundles product and platform diagnostics supporting Consul, Nomad, TFE, and Vault.";

Fixed. Thanks!
