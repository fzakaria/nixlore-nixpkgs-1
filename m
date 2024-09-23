From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gmt: fix build
Date: Mon, 23 Sep 2024 15:17:08 +0000
Message-ID: <343919.rc1771657774@nixpkgs.nixlore.dev>
In-Reply-To: <343919.patch.fafffddcf966@nixpkgs.nixlore.dev>
References: <343919@nixpkgs.nixlore.dev> <343919.patch.fafffddcf966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343919#discussion_r1771657774
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gm/gmt/package.nix b/pkgs/by-name/gm/gmt/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +  ghostscript,
> +  dcw-gmt,
> +  gshhg-gmt,
> +  libxml2,
> +}:
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "gmt";
> +  version = "6.5.0";

```suggestion
  version = "6.5.0";

```
