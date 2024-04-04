From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ocaml-lua: init at 1.8
Date: Thu, 04 Apr 2024 14:05:39 +0000
Message-ID: <301173.rc1551758422@nixpkgs.nixlore.dev>
In-Reply-To: <301173.patch.8d598983ae87@nixpkgs.nixlore.dev>
References: <301173@nixpkgs.nixlore.dev> <301173.patch.8d598983ae87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301173#discussion_r1551758422
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocaml-lua/default.nix b/pkgs/development/ocaml-modules/ocaml-lua/default.nix
> @@ -0,0 +1,39 @@
> +{ lib, fetchFromGitHub, buildDunePackage, lua5_1, pkg-config }:
> +
> +buildDunePackage {
> +  pname = "ocaml-lua";
> +  version = "1.8";
> +
> +  duneVersion = "3";
> +

```suggestion
```

This line is not needed.
