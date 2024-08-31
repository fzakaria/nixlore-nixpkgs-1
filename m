From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] authentik: move inlined python modules to the standard python modules
Date: Sat, 31 Aug 2024 18:16:14 +0000
Message-ID: <338629.rc1739894359@nixpkgs.nixlore.dev>
In-Reply-To: <338629.rc1739742363@nixpkgs.nixlore.dev>
References: <338629@nixpkgs.nixlore.dev> <338629.rc1739742363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338629#discussion_r1739894359
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/authentik/package.nix b/pkgs/by-name/au/authentik/package.nix
> @@ -110,75 +110,6 @@ let
>    python = python312.override {
>      self = python;
>      packageOverrides = final: prev: {
> -      django-tenants = prev.buildPythonPackage rec {
> -        pname = "django-tenants";
> -        version = "unstable-2024-01-11";
> -        src = fetchFromGitHub {
> -          owner = "rissson";

Updated to make use of the fork
