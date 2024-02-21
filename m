From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprlock: init at 0.1.0
Date: Wed, 21 Feb 2024 09:42:56 +0000
Message-ID: <290344.rc1497194603@nixpkgs.nixlore.dev>
In-Reply-To: <290344.patch.051c623791f6@nixpkgs.nixlore.dev>
References: <290344@nixpkgs.nixlore.dev> <290344.patch.051c623791f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290344#discussion_r1497194603
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprlock/package.nix b/pkgs/by-name/hy/hyprlock/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +, wayland
> +, wayland-protocols
> +, cairo
> +, pango
> +, unstableGitUpdater
> +}:
> +
> +stdenv.mkDerivation rec {

`rec` doesn't look necessary here.
