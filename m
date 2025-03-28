From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] az-pim-cli: init at 1.6.0
Date: Fri, 28 Mar 2025 21:37:29 +0000
Message-ID: <393900.rc2019442076@nixpkgs.nixlore.dev>
In-Reply-To: <393900.patch.e38440d5c46f@nixpkgs.nixlore.dev>
References: <393900@nixpkgs.nixlore.dev> <393900.patch.e38440d5c46f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393900#discussion_r2019442076
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/az/az-pim-cli/package.nix b/pkgs/by-name/az/az-pim-cli/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  pname = "az-pim-cli";
> +  version = "1.6.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "netr0m";
> +    repo = "az-pim-cli";
> +    rev = "v${finalAttrs.version}";
> +    sha256 = "sha256-Zi/DNTroMews4PvPCeLWSq74xWdZ22NO2VtmW91zcfs=";

```suggestion
    tag = "v${finalAttrs.version}";
    hash = "sha256-Zi/DNTroMews4PvPCeLWSq74xWdZ22NO2VtmW91zcfs=";
```
