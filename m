From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grav: init at 1.7.48 (also add service module)
Date: Tue, 31 Dec 2024 13:23:34 +0000
Message-ID: <361808.rc1900111710@nixpkgs.nixlore.dev>
In-Reply-To: <361808.patch.af031b38b94f@nixpkgs.nixlore.dev>
References: <361808@nixpkgs.nixlore.dev> <361808.patch.af031b38b94f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361808#discussion_r1900111710
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grav/package.nix b/pkgs/by-name/gr/grav/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  inherit version;
> +
> +  src = fetchzip {
> +    url = "https://github.com/getgrav/grav/releases/download/${version}/grav-admin-v${version}.zip";
> +    hash = "sha256-e8WpdO0n3pY4Ajs1fvMkMI+CrR6uMitswvYS5rxal4g=";
> +  };
> +
> +  patches = [ ./01-nix.patch ];

Add a comment to explain a bit what the patch does.
