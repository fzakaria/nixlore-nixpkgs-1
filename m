From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.vdom:_0.2_=E2=86=92_0.3_(renamed_?= =?utf-8?q?from_ocaml-vdom)?=
Date: Tue, 20 May 2025 08:22:37 +0000
Message-ID: <408850.rc2097309410@nixpkgs.nixlore.dev>
In-Reply-To: <408850.patch.1d08bc17dd7c@nixpkgs.nixlore.dev>
References: <408850@nixpkgs.nixlore.dev> <408850.patch.1d08bc17dd7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408850#discussion_r2097309410
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/vdom/default.nix b/pkgs/development/ocaml-modules/vdom/default.nix
> @@ -1,21 +1,21 @@
> [...]
>  
>  buildDunePackage rec {
> -  pname = "ocaml-vdom";
> -  version = "0.2";
> +  pname = "vdom";
> +  version = "0.3";
>    minimalOCamlVersion = "4.08";
>    duneVersion = "3";

This line can be removed.
