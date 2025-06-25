From: "lonerOrz" <lonerOrz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] schedule: init at 0-unstable-2025-03-17
Date: Wed, 25 Jun 2025 05:59:23 +0000
Message-ID: <419639.rc2165853446@nixpkgs.nixlore.dev>
In-Reply-To: <419639.patch.b4cd4ab074fd@nixpkgs.nixlore.dev>
References: <419639@nixpkgs.nixlore.dev> <419639.patch.b4cd4ab074fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419639#discussion_r2165853446
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/schedule/package.nix b/pkgs/by-name/sc/schedule/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  meson,
> +  ninja,
> +  pkg-config,
> +  wrapGAppsHook4,
> +  stdenv,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {

`finalAttrs` isn't needed here — no attributes from the final set are being referenced
