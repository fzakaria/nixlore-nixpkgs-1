From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kdeconnect-macos: init at master-5196-macos
Date: Mon, 14 Jul 2025 14:02:12 +0000
Message-ID: <425048.rc2205028524@nixpkgs.nixlore.dev>
In-Reply-To: <425048.patch.e8bcdcdb4153@nixpkgs.nixlore.dev>
References: <425048@nixpkgs.nixlore.dev> <425048.patch.e8bcdcdb4153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425048#discussion_r2205028524
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kd/kdeconnect-macos/package.nix b/pkgs/by-name/kd/kdeconnect-macos/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +let
> +  self = stdenv.mkDerivation rec {
> +    pname = "kdeconnect-macos";
> +    version = "master-5196-macos";
> +
> +    src = fetchurl ({
> +      url = "https://cdn.kde.org/ci-builds/network/kdeconnect-kde/master/macos-arm64/kdeconnect-kde-${version}-clang-arm64.dmg";
> +      hash = "sha256-q4hbWJJNYsF2YjGguTdb+gwg7FxUpZ9LHlriWNfCKpM="; # This will need to be updated with actual hash

```suggestion
      hash = "sha256-q4hbWJJNYsF2YjGguTdb+gwg7FxUpZ9LHlriWNfCKpM=";
```
