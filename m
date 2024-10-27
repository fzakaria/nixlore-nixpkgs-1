From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] candy-icons: unstable-2023-12-31 -> 0-unstable-2024-10-22
Date: Sun, 27 Oct 2024 16:14:18 +0000
Message-ID: <351624.rc1818133410@nixpkgs.nixlore.dev>
In-Reply-To: <351624.patch.3611af436e4f@nixpkgs.nixlore.dev>
References: <351624@nixpkgs.nixlore.dev> <351624.patch.3611af436e4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351624#discussion_r1818133410
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/candy-icons/package.nix b/pkgs/by-name/ca/candy-icons/package.nix
> @@ -1,23 +1,22 @@
> [...]
> +  fetchFromGitHub,
> +  gtk3,
>  }:
>  
>  stdenvNoCC.mkDerivation {
>    pname = "candy-icons";
> -  version = "unstable-2023-12-31";
> +  version = "2024-10-22";

The version should be `0-unstable-2024-10-22`: https://github.com/NixOS/nixpkgs/tree/master/pkgs#versioning
