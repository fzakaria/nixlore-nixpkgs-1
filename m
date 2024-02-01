From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php81: patch for libxml2.12
Date: Thu, 01 Feb 2024 09:46:11 +0000
Message-ID: <283175.rc1474134998@nixpkgs.nixlore.dev>
In-Reply-To: <283175.rc1474125518@nixpkgs.nixlore.dev>
References: <283175@nixpkgs.nixlore.dev> <283175.rc1474125518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283175#discussion_r1474134998
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/php/8.1.nix b/pkgs/development/interpreters/php/8.1.nix
> @@ -4,6 +4,7 @@ let
>    base = callPackage ./generic.nix (_args // {
>      version = "8.1.27";
>      hash = "sha256-oV/XPqRPLfMLB9JHhuB9GUiw6j7tC4uEVzXVANwov/E=";
> +    extraPatches = [ ./libxml212.patch ];

Fixed
