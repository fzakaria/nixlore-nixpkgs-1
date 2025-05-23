From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.tar: 2.6.0 -> 3.3.0 and tar-eio: init at 3.3.0
Date: Fri, 23 May 2025 20:24:40 +0000
Message-ID: <410204.rc2105369666@nixpkgs.nixlore.dev>
In-Reply-To: <410204.patch.f544cd3181a1@nixpkgs.nixlore.dev>
References: <410204@nixpkgs.nixlore.dev> <410204.patch.f544cd3181a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410204#discussion_r2105369666
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/tar/eio.nix b/pkgs/development/ocaml-modules/tar/eio.nix
> @@ -0,0 +1,26 @@
> [...]
> +  git,
> +}:
> +
> +buildDunePackage {
> +  pname = "tar-eio";
> +  inherit (tar) version src doCheck;
> +
> +  minimalOCamlVersion = "5.0";

```suggestion
  minimalOCamlVersion = "5.1";
```
