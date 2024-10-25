From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cosmic-player: init at unstable-2024-03-13
Date: Fri, 25 Oct 2024 06:34:53 +0000
Message-ID: <350710.rc1816082865@nixpkgs.nixlore.dev>
In-Reply-To: <350710.patch.0f1f39a0d691@nixpkgs.nixlore.dev>
References: <350710@nixpkgs.nixlore.dev> <350710.patch.0f1f39a0d691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350710#discussion_r1816082865
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-player/package.nix b/pkgs/by-name/co/cosmic-player/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +  libxkbcommon,
> +  wayland,
> +  xorg,
> +}:
> +
> +rustPlatform.buildRustPackage {
> +  pname = "cosmic-player";
> +  version = "0-unstable-2024-06-10";

Version does not match the commit message
