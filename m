From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefly-iii: add updateScript
Date: Thu, 20 Jun 2024 10:12:55 +0000
Message-ID: <321100.rc1647339710@nixpkgs.nixlore.dev>
In-Reply-To: <321100.rc1646874398@nixpkgs.nixlore.dev>
References: <321100@nixpkgs.nixlore.dev> <321100.rc1646874398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321100#discussion_r1647339710
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firefly-iii/package.nix b/pkgs/by-name/fi/firefly-iii/package.nix
> @@ -33,14 +36,23 @@ let
>    };
>  in
>  
> -phpPackage.buildComposerProject (finalAttrs: {

Good point. I've added it again.
