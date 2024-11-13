From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] gtklock: 3.0.0 -> 4.0.0 and plugins
Date: Wed, 13 Nov 2024 12:34:52 +0000
Message-ID: <350671.rc1840191051@nixpkgs.nixlore.dev>
In-Reply-To: <350671.rc1822704135@nixpkgs.nixlore.dev>
References: <350671@nixpkgs.nixlore.dev> <350671.rc1822704135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350671#discussion_r1840191051
X-GitHub-Login: Aleksanaa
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

Oh I forgot `nixpkgs-review` actually doesn't run `passthru.tests`
