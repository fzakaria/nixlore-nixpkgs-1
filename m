From: "genga898" <genga898@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] az-pim-cli: init at 1.6.0
Date: Fri, 28 Mar 2025 06:25:43 +0000
Message-ID: <393900.rc2017997253@nixpkgs.nixlore.dev>
In-Reply-To: <393900.patch.e38440d5c46f@nixpkgs.nixlore.dev>
References: <393900@nixpkgs.nixlore.dev> <393900.patch.e38440d5c46f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393900#discussion_r2017997253
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/az/az-pim-cli/package.nix b/pkgs/by-name/az/az-pim-cli/package.nix
> @@ -0,0 +1,35 @@
> +{
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +  nix-update-script,

```suggestion
  nix-update-script,
  buildPackages,
  installShellFiles,
```
