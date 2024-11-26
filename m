From: "71rd" <71rd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] outfly: init at v0.14.0
Date: Tue, 26 Nov 2024 18:35:47 +0000
Message-ID: <337116.rc1859059918@nixpkgs.nixlore.dev>
In-Reply-To: <337116.rc1859012307@nixpkgs.nixlore.dev>
References: <337116@nixpkgs.nixlore.dev> <337116.rc1859012307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337116#discussion_r1859059918
X-GitHub-Login: 71rd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ou/outfly/package.nix b/pkgs/by-name/ou/outfly/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +    hash = "sha256-FRvu3FgbT3i5888ll573nhb7naYx04Oi8nrcfgEHxUo=";
> +  };
> +
> +  buildNoDefaultFeatures = true;
> +  buildFeatures = [
> +    "embed_assets"
> +    "x11"
> +    "wayland"

This pull-request originally had feature flags for x11, wayland, openGL, and vulkan, but those were removed to simplify the package.
For this and other reasons the package was built with ''noDefaultFeatures" and required explicitly enabling features.

The current release does not require explicitly selecting features, since both game and pull-request changed since it was first submitted, and just happened to still be there
