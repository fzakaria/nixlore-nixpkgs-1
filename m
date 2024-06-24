From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] base16-schemes: unstable-2024-01-14 -> unstable-2024-06-21
Date: Mon, 24 Jun 2024 18:56:22 +0000
Message-ID: <321853.rc1651485976@nixpkgs.nixlore.dev>
In-Reply-To: <321853.rc1649833311@nixpkgs.nixlore.dev>
References: <321853@nixpkgs.nixlore.dev> <321853.rc1649833311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321853#discussion_r1651485976
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/base16-schemes/default.nix b/pkgs/data/themes/base16-schemes/default.nix
> @@ -7,8 +7,8 @@ stdenv.mkDerivation (finalAttrs: {
>    src = fetchFromGitHub {
>      owner = "tinted-theming";
>      repo = "schemes";

Yes, we should replace "unstable-2024-01-14"; with the date corresponding to the commit.
