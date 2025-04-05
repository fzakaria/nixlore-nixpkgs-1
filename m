From: "PaleNeutron" <PaleNeutron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Dataframe_image init
Date: Sat, 05 Apr 2025 15:21:02 +0000
Message-ID: <388352.rc2029896207@nixpkgs.nixlore.dev>
In-Reply-To: <388352.patch.f8f3422e6bd1@nixpkgs.nixlore.dev>
References: <388352@nixpkgs.nixlore.dev> <388352.patch.f8f3422e6bd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388352#discussion_r2029896207
X-GitHub-Login: PaleNeutron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dataframe_image/default.nix b/pkgs/development/python-modules/dataframe_image/default.nix
> @@ -0,0 +1,126 @@
> +{
> +  stdenv,
> +  pkgs,
> +  lib,
> +  buildPythonPackage,
> +  fetchFromGitHub,
> +  python3Packages,
> +  texlive,

I'm not familiar with nixpkgs, if it could, texlive could be marked as optional. It is only used during export notebook contains dataframe to pdf.
