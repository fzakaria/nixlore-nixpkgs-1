From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] tdf: unstable-2024-10-09 -> 0.2.0
Date: Tue, 10 Dec 2024 12:41:07 +0000
Message-ID: <361832.rc1878027126@nixpkgs.nixlore.dev>
In-Reply-To: <361832.patch.fea4c740392a@nixpkgs.nixlore.dev>
References: <361832@nixpkgs.nixlore.dev> <361832.patch.fea4c740392a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361832#discussion_r1878027126
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/td/tdf/package.nix b/pkgs/by-name/td/tdf/package.nix
> @@ -8,25 +8,21 @@
>    poppler,
>  }:
>  
> -rustPlatform.buildRustPackage {
> +rustPlatform.buildRustPackage rec {
>    pname = "tdf";
> -  version = "0-unstable-2024-10-09";
> +  version = "0.2.0";

(note: 0.2.0 has no tag as of now)
