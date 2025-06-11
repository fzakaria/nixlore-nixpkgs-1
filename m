From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tweag-credential-helper: init at 0.0.5
Date: Wed, 11 Jun 2025 14:47:28 +0000
Message-ID: <415858.rc2140398476@nixpkgs.nixlore.dev>
In-Reply-To: <415858.patch.d1e3f99433a4@nixpkgs.nixlore.dev>
References: <415858@nixpkgs.nixlore.dev> <415858.patch.d1e3f99433a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415858#discussion_r2140398476
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tw/tweag-credential-helper/package.nix b/pkgs/by-name/tw/tweag-credential-helper/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-uPQwJ61ikuUjHdkqlSGhosqTjZqTSKc+TpSWblSGb0E=";
> +
> +  env.CGO_ENABLED = "0";
> +  ldflags = [
> +    "-s"
> +    "-X main.version=${finalAttrs.version}"

nit: there is no var version in 0.0.5, but it exists on main and having it anyway isn't fatal, so we can keep it imo.
