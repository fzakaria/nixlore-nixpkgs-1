From: "nickgerace" <nickgerace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reindeer: unstable-2024-03-06 -> 2024.03.11.00
Date: Wed, 13 Mar 2024 22:11:25 +0000
Message-ID: <295697.rc1523973026@nixpkgs.nixlore.dev>
In-Reply-To: <295697.rc1523955162@nixpkgs.nixlore.dev>
References: <295697@nixpkgs.nixlore.dev> <295697.rc1523955162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295697#discussion_r1523973026
X-GitHub-Login: nickgerace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/reindeer/default.nix b/pkgs/development/tools/reindeer/default.nix
> @@ -11,16 +11,16 @@
>  
>  rustPlatform.buildRustPackage rec {
>    pname = "reindeer";
> -  version = "unstable-2024-03-06";
> +  version = "unstable-2024-03-12";

This file predates the releases for context. Good change!
