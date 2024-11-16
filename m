From: "qubitnano" <qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] unifi: 8.5.6 -> 8.6.9
Date: Sat, 16 Nov 2024 04:50:40 +0000
Message-ID: <355103.rc1844907146@nixpkgs.nixlore.dev>
In-Reply-To: <355103.patch.0fcf5c1a61eb@nixpkgs.nixlore.dev>
References: <355103@nixpkgs.nixlore.dev> <355103.patch.0fcf5c1a61eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355103#discussion_r1844907146
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unifi/package.nix b/pkgs/by-name/un/unifi/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "unifi-controller";
> +  version = "8.6.9";
> +
> +  # see https://community.ui.com/releases / https://www.ui.com/download/unifi
> +  src = fetchurl {
> +    url = "https://dl.ui.com/unifi/${version}/unifi_sysvinit_all.deb";
> +    sha256 = "sha256-004ZJEoj23FyFEBznqrpPzQ9E6DYpD7gBxa3ewSunIo=";

```suggestion
    hash = "sha256-004ZJEoj23FyFEBznqrpPzQ9E6DYpD7gBxa3ewSunIo=";
```
