From: "zi3m5f" <zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swaylock-plugin: init at unstable-2025-01-28
Date: Thu, 31 Oct 2024 14:42:58 +0000
Message-ID: <352330.rc1824599256@nixpkgs.nixlore.dev>
In-Reply-To: <352330.rc1824221641@nixpkgs.nixlore.dev>
References: <352330@nixpkgs.nixlore.dev> <352330.rc1824221641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352330#discussion_r1824599256
X-GitHub-Login: zi3m5f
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

See below. Dismissing this as `nitpick` without discussion seems kind of "I know it better and don't have to reason about it" :-1:
