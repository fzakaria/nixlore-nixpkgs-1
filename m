From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixi-pack: init at 0.3.1
Date: Tue, 31 Dec 2024 09:41:07 +0000
Message-ID: <369397.rc1900016773@nixpkgs.nixlore.dev>
In-Reply-To: <369397.patch.aed1103e1ae4@nixpkgs.nixlore.dev>
References: <369397@nixpkgs.nixlore.dev> <369397.patch.aed1103e1ae4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369397#discussion_r1900016773
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pixi-pack/package.nix b/pkgs/by-name/pi/pixi-pack/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  # As the version is updated, the number of failed tests continues to grow.
> +  doCheck = false;
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +  doInstallCheck = true;
> +  passthru.updateScript = nix-update-script { };
> +  meta = {

```suggestion
  passthru.updateScript = nix-update-script { };

  meta = {
```
