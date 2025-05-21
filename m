From: "Rishabh5321" <Rishabh5321@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.05] better-control: init at 6.11.6
Date: Wed, 21 May 2025 05:10:10 +0000
Message-ID: <409283.rc2099357810@nixpkgs.nixlore.dev>
In-Reply-To: <409283.patch.2011f92c6bc9@nixpkgs.nixlore.dev>
References: <409283@nixpkgs.nixlore.dev> <409283.patch.2011f92c6bc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409283#discussion_r2099357810
X-GitHub-Login: Rishabh5321
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/better-control/package.nix b/pkgs/by-name/be/better-control/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +  gobject-introspection,
> +  upower,
> +  nix-update-script,
> +}:
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "better-control";
> +  version = "v6.11.6";

Will be changing this according to nix pkg conventions.
