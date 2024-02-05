From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Plasma 6
Date: Mon, 05 Feb 2024 17:00:16 +0000
Message-ID: <286522.rc1478584468@nixpkgs.nixlore.dev>
In-Reply-To: <286522.patch.ff303455f342@nixpkgs.nixlore.dev>
References: <286522@nixpkgs.nixlore.dev> <286522.patch.ff303455f342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286522#discussion_r1478584468
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libappimage/package.nix b/pkgs/by-name/li/libappimage/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +    strictDeps = true;
> +
> +    meta = with lib; {
> +      description = "Implements functionality for dealing with AppImage files";
> +      homepage = "https://github.com/AppImageCommunity/libappimage/";
> +      license = licenses.mit;
> +      maintainers = with maintainers; [];
> +      platforms = platforms.all;

Upstream only tests linux https://github.com/AppImageCommunity/libappimage/blob/master/.github/workflows/main.yml , so we should set that here I think
