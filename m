From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] river-ultitile: init at 1.3.0
Date: Sun, 22 Jun 2025 19:46:00 +0000
Message-ID: <419073.rc2160452920@nixpkgs.nixlore.dev>
In-Reply-To: <419073.patch.173c62d2ca5b@nixpkgs.nixlore.dev>
References: <419073@nixpkgs.nixlore.dev> <419073.patch.173c62d2ca5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419073#discussion_r2160452920
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/river-ultitile/package.nix b/pkgs/by-name/ri/river-ultitile/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +  wayland,
> +  wayland-protocols,
> +  wayland-scanner,
> +  zig_0_14,
> +}:
> +
> +let
> +  programName = "river-ultitle";

Is this correct or should this be `river-ultitile`?
