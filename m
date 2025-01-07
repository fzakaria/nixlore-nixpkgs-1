From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hcdiag: init at 0.5.5
Date: Tue, 07 Jan 2025 15:35:04 +0000
Message-ID: <371689.rc1905641149@nixpkgs.nixlore.dev>
In-Reply-To: <371689.patch.fe075cbcc161@nixpkgs.nixlore.dev>
References: <371689@nixpkgs.nixlore.dev> <371689.patch.fe075cbcc161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371689#discussion_r1905641149
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hc/hcdiag/package.nix b/pkgs/by-name/hc/hcdiag/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-ZzSGBw7DRh/VSDtXoMgJpGWVmJUF2G2yZaae+fKklMc=";
> +  };
> +
> +  vendorHash = "sha256-MJg6mqG1bn941LqIr0TQhcgWBCwUtfujdpqf4rgCrWM=";
> +
> +  meta = with lib; {
> +    description = "hcdiag collects and bundles product and platform diagnostics supporting Consul, Nomad, TFE, and Vault.";

Please read `pkgs/README.md` for guidelines on description.
