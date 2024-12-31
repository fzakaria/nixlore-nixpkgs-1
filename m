From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixi-pack: init at 0.3.1
Date: Tue, 31 Dec 2024 09:41:34 +0000
Message-ID: <369397.rc1900017000@nixpkgs.nixlore.dev>
In-Reply-To: <369397.patch.aed1103e1ae4@nixpkgs.nixlore.dev>
References: <369397@nixpkgs.nixlore.dev> <369397.patch.aed1103e1ae4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369397#discussion_r1900017000
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pixi-pack/package.nix b/pkgs/by-name/pi/pixi-pack/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    versionCheckHook
> +  ];
> +  doInstallCheck = true;
> +  passthru.updateScript = nix-update-script { };
> +  meta = {
> +    description = "Pack and unpack conda environments created with pixi";
> +    homepage = "https://github.com/Quantco/pixi-pack";
> +    license = lib.licenses.bsd3;

```suggestion
    homepage = "https://github.com/Quantco/pixi-pack";
    changelog = "https://github.com/Quantco/pixi-pack/releases/tag/v${version}";
    license = lib.licenses.bsd3;
```
