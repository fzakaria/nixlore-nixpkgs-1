From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dawarich: init at 0.37.3, nixos/dawarich: init
Date: Thu, 18 Dec 2025 23:43:33 +0000
Message-ID: <423867.rc2633036618@nixpkgs.nixlore.dev>
In-Reply-To: <423867.rc2535299010@nixpkgs.nixlore.dev>
References: <423867@nixpkgs.nixlore.dev> <423867.rc2535299010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423867#discussion_r2633036618
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/dawarich/package.nix b/pkgs/by-name/da/dawarich/package.nix
> @@ -0,0 +1,167 @@
> [...]
> +  gemset ? import ./gemset.nix,
> +  sources ? lib.importJSON ./sources.json,
> +  unpatchedSource ? fetchFromGitHub {
> +    owner = "Freika";
> +    repo = "dawarich";
> +    tag = sources.version;
> +    inherit (sources) hash;
> +  },

I don't like it, but sure, we can keep it like this.
