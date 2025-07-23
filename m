From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloud-spreed-signaling: init at 2.0.3
Date: Wed, 23 Jul 2025 11:51:16 +0000
Message-ID: <392811.rc2225316857@nixpkgs.nixlore.dev>
In-Reply-To: <392811.patch.49464e01a18f@nixpkgs.nixlore.dev>
References: <392811@nixpkgs.nixlore.dev> <392811.patch.49464e01a18f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392811#discussion_r2225316857
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nextcloud-spreed-signaling/package.nix b/pkgs/by-name/ne/nextcloud-spreed-signaling/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +  nix-update-script,
> +}:
> +
> +buildGoModule (finalAttrs: {
> +  name = "nextcloud-spreed-signaling";

```suggestion
  pname = "nextcloud-spreed-signaling";
```
