From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flexbv-free: init at 5.0687
Date: Mon, 13 Jul 2026 10:53:17 +0000
Message-ID: <395609.rc3570030922@nixpkgs.nixlore.dev>
In-Reply-To: <395609.patch.45666a27c051@nixpkgs.nixlore.dev>
References: <395609@nixpkgs.nixlore.dev> <395609.patch.45666a27c051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395609#discussion_r3570030922
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flexbv-free/package.nix b/pkgs/by-name/fl/flexbv-free/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  gtk3,
> +  glib,
> +  fetchurl,
> +}:
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "flexbv-free";
> +  version = "5.0687";
> +

```suggestion

  __structuredAttrs = true;
  strictDeps = true;

```
This is required for new packages
