From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] outfieldr: init at 1.1.0
Date: Thu, 15 May 2025 07:13:05 +0000
Message-ID: <407214.rc2090452202@nixpkgs.nixlore.dev>
In-Reply-To: <407214.patch.7a5844a90239@nixpkgs.nixlore.dev>
References: <407214@nixpkgs.nixlore.dev> <407214.patch.7a5844a90239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407214#discussion_r2090452202
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ou/outfieldr/package.nix b/pkgs/by-name/ou/outfieldr/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  stdenv,
> +  zig_0_14,
> +}:
> +
> +let
> +  zig = zig_0_14;
> +in
> +stdenv.mkDerivation rec {

Maybe consider using `(finalAttrs:` instead of `rec` to improve flexibility on override (see #315337)
