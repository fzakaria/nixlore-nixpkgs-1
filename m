From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] power-profiles-daemon: 0.13 -> 0.20
Date: Mon, 19 Feb 2024 12:37:58 +0000
Message-ID: <289748.rc1494488536@nixpkgs.nixlore.dev>
In-Reply-To: <289748.rc1494451135@nixpkgs.nixlore.dev>
References: <289748@nixpkgs.nixlore.dev> <289748.rc1494451135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289748#discussion_r1494488536
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/power-profiles-daemon/default.nix b/pkgs/os-specific/linux/power-profiles-daemon/default.nix
> @@ -95,13 +91,13 @@ stdenv.mkDerivation rec {
> [...]
>        tests/integration-test.py \
>        tests/unittest_inspector.py
> +
> +    patchShebangs --host \
> +      src/powerprofilesctl
>    '';
>  
>    postCheck = ''

https://gitlab.freedesktop.org/upower/power-profiles-daemon/-/commit/718fde54d22e1bf486cd56463866a70cd1d18429
