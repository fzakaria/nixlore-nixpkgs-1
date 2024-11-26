From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] outfly: init at v0.14.0
Date: Tue, 26 Nov 2024 17:55:11 +0000
Message-ID: <337116.rc1859012307@nixpkgs.nixlore.dev>
In-Reply-To: <337116.patch.19cc9e9ad205@nixpkgs.nixlore.dev>
References: <337116@nixpkgs.nixlore.dev> <337116.patch.19cc9e9ad205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337116#discussion_r1859012307
X-GitHub-Login: pluiedev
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

Would having enable flags for X11 and Wayland be useful? (Non-blocking, might be future work)
