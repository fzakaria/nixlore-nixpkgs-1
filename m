From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chadwm: init at 0-unstable-2024-02-14
Date: Thu, 22 Feb 2024 22:35:59 +0000
Message-ID: <290526.rc1500022998@nixpkgs.nixlore.dev>
In-Reply-To: <290526.rc1498953520@nixpkgs.nixlore.dev>
References: <290526@nixpkgs.nixlore.dev> <290526.rc1498953520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290526#discussion_r1500022998
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chadwm/package.nix b/pkgs/by-name/ch/chadwm/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +, feh
> +, acpi
> +, rofi
> +}:
> +
> +stdenv.mkDerivation {
> +  name = "chadwm";
> +  version = "unstable-2024-02-14";

very strange, the last time i added a package starting with 0.0.0 i was told to take it off.
