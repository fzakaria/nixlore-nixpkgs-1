From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefly-iii: add updateScript
Date: Thu, 20 Jun 2024 03:18:35 +0000
Message-ID: <321100.rc1646874398@nixpkgs.nixlore.dev>
In-Reply-To: <321100.patch.2a501003c7cc@nixpkgs.nixlore.dev>
References: <321100@nixpkgs.nixlore.dev> <321100.patch.2a501003c7cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321100#discussion_r1646874398
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firefly-iii/package.nix b/pkgs/by-name/fi/firefly-iii/package.nix
> @@ -33,14 +36,23 @@ let
>    };
>  in
>  
> -phpPackage.buildComposerProject (finalAttrs: {

Given that the docs use `finalAttrs` let's keep it that way. I know that when I'm trying to copy nix expressions myself being able to match `finalAttrs` with what's given in the docs is easier than understanding what `_` does.
