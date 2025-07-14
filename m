From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] models-dev: init at 0-unstable-2025-07-14
Date: Mon, 14 Jul 2025 09:53:41 +0000
Message-ID: <424373.rc2204411176@nixpkgs.nixlore.dev>
In-Reply-To: <424373.patch.419678255eae@nixpkgs.nixlore.dev>
References: <424373@nixpkgs.nixlore.dev> <424373.patch.419678255eae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424373#discussion_r2204411176
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/models-dev/package.nix b/pkgs/by-name/mo/models-dev/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +  '';
> +
> +  passthru.updateScript = nix-update-script {
> +    extraArgs = [ "--version=branch" ];
> +  };
> +
> +  meta = {
> +    description = "Models.dev is a comprehensive open-source database of AI model specifications, pricing, and capabilities.";

```suggestion
    description = "Comprehensive open-source database of AI model specifications, pricing, and capabilities";
```
https://nixos.org/manual/nixpkgs/unstable/#var-meta-description
