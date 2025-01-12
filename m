From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hcdiag: init at 0.5.5
Date: Sun, 12 Jan 2025 17:33:53 +0000
Message-ID: <371689.rc1912498692@nixpkgs.nixlore.dev>
In-Reply-To: <371689.patch.fe075cbcc161@nixpkgs.nixlore.dev>
References: <371689@nixpkgs.nixlore.dev> <371689.patch.fe075cbcc161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371689#discussion_r1912498692
X-GitHub-Login: GaetanLepage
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

```suggestion
    description = "Collects and bundles product and platform diagnostics supporting Consul, Nomad, TFE, and Vault";
```
https://nixos.org/manual/nixpkgs/unstable/#var-meta-description
