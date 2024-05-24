From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] adguard-exporter: init at 0-unstable-2020-11-07, add service
Date: Fri, 24 May 2024 14:07:30 +0000
Message-ID: <314291.rc1613544238@nixpkgs.nixlore.dev>
In-Reply-To: <314291.patch.842849b4e6ae@nixpkgs.nixlore.dev>
References: <314291@nixpkgs.nixlore.dev> <314291.patch.842849b4e6ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314291#discussion_r1613544238
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ad/adguard-exporter/package.nix b/pkgs/by-name/ad/adguard-exporter/package.nix
> @@ -0,0 +1,21 @@
> +{ lib, buildGoModule, fetchFromGitHub }:
> +
> +buildGoModule {
> +  name = "adguard-exporter";

```suggestion
  pname = "adguard-exporter";
  version = "0-unstable-2020-11-07";
```

See https://github.com/NixOS/nixpkgs/tree/master/pkgs#package-naming
