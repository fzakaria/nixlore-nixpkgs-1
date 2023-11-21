From: "a-kenji" <a-kenji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] satty: init at 0.7.0
Date: Tue, 21 Nov 2023 18:53:21 +0000
Message-ID: <268980.rc1401031962@nixpkgs.nixlore.dev>
In-Reply-To: <268980.rc1400945059@nixpkgs.nixlore.dev>
References: <268980@nixpkgs.nixlore.dev> <268980.rc1400945059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268980#discussion_r1401031962
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/satty/package.nix b/pkgs/by-name/sa/satty/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +, gtk4
> +, libadwaita
> +, pango
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "satty";
> +  version = "main-2023-11-21";

The tagged release would mean vendoring the lock file and carrying a patch. The fix for that is only after the tagged release.
