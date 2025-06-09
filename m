From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] sddm.theme => sddm.themePackage
Date: Mon, 09 Jun 2025 08:59:43 +0000
Message-ID: <412905.rc2135333784@nixpkgs.nixlore.dev>
In-Reply-To: <412905.patch.d5bb0276e382@nixpkgs.nixlore.dev>
References: <412905@nixpkgs.nixlore.dev> <412905.patch.d5bb0276e382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412905#discussion_r2135333784
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/catppuccin-sddm/package.nix b/pkgs/by-name/ca/catppuccin-sddm/package.nix
> @@ -1,69 +1,51 @@
> [...]
> +  src = stdenvNoCC.mkDerivation {
> +    pname = "${pname}-src";
> +    inherit version;
> +
> +    src = fetchFromGitHub {
> +      owner = "catppuccin";
> +      repo = "sddm";
> +      rev = "v${version}";

`rev` -> `tag`
