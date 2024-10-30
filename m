From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] gtklock: 3.0.0 -> 4.0.0 and plugins
Date: Wed, 30 Oct 2024 13:59:38 +0000
Message-ID: <350671.rc1822704135@nixpkgs.nixlore.dev>
In-Reply-To: <350671.patch.48c03f11aae9@nixpkgs.nixlore.dev>
References: <350671@nixpkgs.nixlore.dev> <350671.patch.48c03f11aae9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350671#discussion_r1822704135
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gt/gtklock/package.nix b/pkgs/by-name/gt/gtklock/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +  pam,
> +  gtk-session-lock,
> +  runCommand,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "gtklock";
> +  # Must run nixpkgs-review between version changes

What you actually mean is that we want to check the plugins with nixpkgs-review, right?
