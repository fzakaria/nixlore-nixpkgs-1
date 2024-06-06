From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spatial-shell: init at 7
Date: Thu, 06 Jun 2024 05:12:27 +0000
Message-ID: <317394.rc1628783725@nixpkgs.nixlore.dev>
In-Reply-To: <317394.patch.e8b10438a697@nixpkgs.nixlore.dev>
References: <317394@nixpkgs.nixlore.dev> <317394.patch.e8b10438a697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317394#discussion_r1628783725
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ezjsonm-encoding/default.nix b/pkgs/development/ocaml-modules/ezjsonm-encoding/default.nix
> @@ -0,0 +1,22 @@
> +{ lib, fetchurl, buildDunePackage, ezjsonm }:
> +
> +buildDunePackage rec {
> +  pname = "ezjsonm-encoding";
> +  version = "2.0.0";
> +
> +  duneVersion = "3";
> +

```suggestion
```

This line is not needed.
