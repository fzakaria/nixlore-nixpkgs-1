From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kdePackages/ecm: add `python3` to `extraPropagatedBuildInputs`
Date: Sun, 21 Apr 2024 18:21:04 +0000
Message-ID: <305692.rc1573876056@nixpkgs.nixlore.dev>
In-Reply-To: <305692.patch.20cd06075456@nixpkgs.nixlore.dev>
References: <305692@nixpkgs.nixlore.dev> <305692.patch.20cd06075456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305692#discussion_r1573876056
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/frameworks/extra-cmake-modules/default.nix b/pkgs/kde/frameworks/extra-cmake-modules/default.nix
> @@ -1,8 +1,16 @@
> [...]
> +}:
>  mkKdeDerivation {
>    pname = "extra-cmake-modules";
>  
> -  outputs = ["out"];
> +  outputs = [ "out" ];
> +
> +  # Packages that have an android APK (e.g. KWeather) require Python3 at build time.

Giga nit: Android, capitalized
