From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kamal-proxy: init at 0.9.1
Date: Tue, 23 Sep 2025 21:24:32 +0000
Message-ID: <415043.rc2373491922@nixpkgs.nixlore.dev>
In-Reply-To: <415043.patch.768e7f8d1683@nixpkgs.nixlore.dev>
References: <415043@nixpkgs.nixlore.dev> <415043.patch.768e7f8d1683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415043#discussion_r2373491922
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kamal-proxy/package.nix b/pkgs/by-name/ka/kamal-proxy/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  env.CGO_ENABLED = 0;
> +
> +  ldflags = [
> +    "-s"
> +  ];
> +
> +  doInstallCheck = true;
> +

```suggestion

  passthru.updateScript = nix-update-script { };

```
