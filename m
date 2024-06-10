From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages.memprof-limits: init at 0.2.1
Date: Mon, 10 Jun 2024 20:18:20 +0000
Message-ID: <318800.rc1633780230@nixpkgs.nixlore.dev>
In-Reply-To: <318800.patch.e8ce6e1823c0@nixpkgs.nixlore.dev>
References: <318800@nixpkgs.nixlore.dev> <318800.patch.e8ce6e1823c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318800#discussion_r1633780230
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/memprof-limits/default.nix b/pkgs/development/ocaml-modules/memprof-limits/default.nix
> @@ -0,0 +1,26 @@
> +{ lib, buildDunePackage, fetchFromGitLab, ocaml }:
> +
> +if (lib.versionOlder ocaml.version "5.0.0") then

```suggestion
if !(lib.versionOlder ocaml.version "5.0.0") then
```
