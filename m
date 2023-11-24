From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] addDriverRunpath: init
Date: Fri, 24 Nov 2023 10:39:16 +0000
Message-ID: <269475.rc1404205580@nixpkgs.nixlore.dev>
In-Reply-To: <269475@nixpkgs.nixlore.dev>
References: <269475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269475#discussion_r1404205580
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/add-hardware-runpath/default.nix b/pkgs/build-support/add-hardware-runpath/default.nix
> @@ -0,0 +1,14 @@
> +{ lib, stdenv }:
> +
> +stdenv.mkDerivation {
> +  name = "add-hardware-runpath";

Perhaps `add-driver-runpath` would be a more fitting name. We're not adding hardware into the runpath somehow but the driver thereof.
