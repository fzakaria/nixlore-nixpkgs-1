From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emcee: init at 0.4.5
Date: Wed, 09 Apr 2025 08:12:18 +0000
Message-ID: <395075.rc2034750262@nixpkgs.nixlore.dev>
In-Reply-To: <395075.patch.3d7faf716eb2@nixpkgs.nixlore.dev>
References: <395075@nixpkgs.nixlore.dev> <395075.patch.3d7faf716eb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395075#discussion_r2034750262
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/em/emcee/package.nix b/pkgs/by-name/em/emcee/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  ldflags = [ "-X main.version=${finalAttrs.version}" ];
> +
> +  doInstallCheck = true;
> +
> +  nativeCheckInputs = [
> +    versionCheckHook
> +  ];
> +

```suggestion

  __darwinAllowLocalNetworking = true;

```
Tests currently fail on darwin.
