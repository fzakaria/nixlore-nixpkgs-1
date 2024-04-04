From: "anmonteiro" <anmonteiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.charInfo_width: remove at 1.1.0
Date: Thu, 04 Apr 2024 07:29:16 +0000
Message-ID: <301462.rc1551077196@nixpkgs.nixlore.dev>
In-Reply-To: <301462.patch.1df795a33f3a@nixpkgs.nixlore.dev>
References: <301462@nixpkgs.nixlore.dev> <301462.patch.1df795a33f3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301462#discussion_r1551077196
X-GitHub-Login: anmonteiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/charInfo_width/default.nix b/pkgs/development/ocaml-modules/charInfo_width/default.nix
> @@ -1,22 +0,0 @@
> -{ lib, fetchzip, buildDunePackage, camomile, result }:

`charInfo_width` has a 2.0 release that should build https://github.com/kandu/charInfo_width/releases/tag/2.0.0
