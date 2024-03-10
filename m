From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] validator-nu: 22.9.29 -> 23.4.11-unstable-2023-12-18
Date: Sun, 10 Mar 2024 19:34:05 +0000
Message-ID: <294774.rc1518967462@nixpkgs.nixlore.dev>
In-Reply-To: <294774.patch.f362114e1f56@nixpkgs.nixlore.dev>
References: <294774@nixpkgs.nixlore.dev> <294774.patch.f362114e1f56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294774#discussion_r1518967462
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/validator-nu/default.nix b/pkgs/tools/text/validator-nu/default.nix
> @@ -10,14 +10,14 @@
>  
>  let
>    pname = "validator-nu";
> -  version = "22.9.29";
> +  version = "2023-12-18";

This version string doesn’t follow the [guidelines](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming) added in #234201.
