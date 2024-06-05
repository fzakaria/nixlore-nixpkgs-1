From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: init at 0.4.1
Date: Wed, 05 Jun 2024 14:52:27 +0000
Message-ID: <270372.rc1627941104@nixpkgs.nixlore.dev>
In-Reply-To: <270372.patch.59255b36ac23@nixpkgs.nixlore.dev>
References: <270372@nixpkgs.nixlore.dev> <270372.patch.59255b36ac23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270372#discussion_r1627941104
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
> @@ -0,0 +1,125 @@
> [...]
> +    owner = "Nexus-Mods";
> +    repo = "NexusMods.App";
> +    rev = "v${version}";
> +    fetchSubmodules = true;
> +    hash = "sha256-FzQphMhiC1g+6qmk/R1v4rq2ldy35NcaWm0RR1UlwLA=";
> +  };
> +  meta = {
> +    description = "Game mod installer, creator and manager";

We could probably just inline this with rec
