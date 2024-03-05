From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Tabby: bump 0.7.0 -> 0.8.3 and add systemd service
Date: Tue, 05 Mar 2024 00:03:36 +0000
Message-ID: <292873.rc1511959056@nixpkgs.nixlore.dev>
In-Reply-To: <292873.patch.db59c4b6929a@nixpkgs.nixlore.dev>
References: <292873@nixpkgs.nixlore.dev> <292873.patch.db59c4b6929a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292873#discussion_r1511959056
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tabby/package.nix b/pkgs/by-name/ta/tabby/package.nix
> @@ -1,36 +1,141 @@
> [...]
> +
> +      1. configure a package override
> +      2. set `services.tabby.acceleration`
> +
> +      For example:
> +        services.tabby.acceleration = "cuda";
> +      Or:
> +        services.tabby.acceleration = "rocm";

It feels backward to mention NixOS module configuration in the warning of a specific package. Perhaps this validation deserves to be in the module instead. A shorter, less-verbose warning could be here instead.
