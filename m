From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reindeer: unstable-2024-03-06 -> 2024.03.11.00
Date: Wed, 13 Mar 2024 21:48:14 +0000
Message-ID: <295697.rc1523955162@nixpkgs.nixlore.dev>
In-Reply-To: <295697.patch.6da4b1f99c17@nixpkgs.nixlore.dev>
References: <295697@nixpkgs.nixlore.dev> <295697.patch.6da4b1f99c17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295697#discussion_r1523955162
X-GitHub-Login: dotlambda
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

Let's use an official release: https://github.com/facebookincubator/reindeer/releases/tag/v2024.03.11.00
```suggestion
  version = "2024.03.11.00";
```
