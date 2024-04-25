From: "qubitnano" <qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perfect_dark: init at 0-unstable-2025-08-25
Date: Thu, 25 Apr 2024 23:19:31 +0000
Message-ID: <306767.rc1580243138@nixpkgs.nixlore.dev>
In-Reply-To: <306767@nixpkgs.nixlore.dev>
References: <306767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306767#discussion_r1580243138
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pd/package.nix b/pkgs/by-name/pd/pd/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +
> +, pkg-config
> +, python3
> +}: let
> +  shortrev = builtins.substring 0 9 rev;
> +in stdenv_32bit.mkDerivation rec {
> +  pname = "pd";
> +  version = shortrev;

```suggestion
  version = "0-unstable-2024-04-25";
```
