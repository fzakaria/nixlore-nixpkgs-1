From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swaylock-plugin: init at unstable-2025-01-28
Date: Thu, 31 Oct 2024 12:53:47 +0000
Message-ID: <352330.rc1824406308@nixpkgs.nixlore.dev>
In-Reply-To: <352330.rc1824221641@nixpkgs.nixlore.dev>
References: <352330@nixpkgs.nixlore.dev> <352330.rc1824221641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352330#discussion_r1824406308
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swaylock-plugin/package.nix b/pkgs/by-name/sw/swaylock-plugin/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +  libxkbcommon,
> +  cairo,
> +  gdk-pixbuf,
> +  pam,
> +  nix-update-script,
> +}:
> +
> +stdenv.mkDerivation (final: {

Updated this, but in the future, prefer doing this kind of nits in a subsequent PR or automate it in nixfmt.

See [automation over process and toil](https://nixos.org/values/#community-values-automation) in the core community values.
