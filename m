From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nushellPlugins.hcl: init at 0.100.0
Date: Wed, 15 Jan 2025 12:43:35 +0000
Message-ID: <363512.rc1916581706@nixpkgs.nixlore.dev>
In-Reply-To: <363512.patch.807f32b33344@nixpkgs.nixlore.dev>
References: <363512@nixpkgs.nixlore.dev> <363512.patch.807f32b33344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363512#discussion_r1916581706
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/nushell/plugins/hcl.nix b/pkgs/shells/nushell/plugins/hcl.nix
> @@ -0,0 +1,43 @@
> [...]
> +  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
> +    IOKit
> +    CoreFoundation
> +  ];
> +
> +  passthru = {
> +    updateScript = nix-update-script { };
> +  };

Just a nit, feel free to ignore

```suggestion
  passthru.updateScript = nix-update-script { };
```
