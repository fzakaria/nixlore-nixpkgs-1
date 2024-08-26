From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] coqPackages.http: init at 0.2.1
Date: Mon, 26 Aug 2024 08:05:01 +0000
Message-ID: <336544.rc1730858859@nixpkgs.nixlore.dev>
In-Reply-To: <336544@nixpkgs.nixlore.dev>
References: <336544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336544#discussion_r1730858859
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/menhir/lib.nix b/pkgs/development/ocaml-modules/menhir/lib.nix
> @@ -1,4 +1,4 @@
> -{ lib, buildDunePackage, coqPackages, version ? "20231231" }:
> +{ lib, buildDunePackage, coqPackages, version ? "20240715" }:

This update is wrong.
