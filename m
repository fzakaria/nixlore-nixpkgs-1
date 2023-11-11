From: "iynaix" <iynaix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geist-font: init at 1.1.0
Date: Sat, 11 Nov 2023 02:49:46 +0000
Message-ID: <264285.rc1390098862@nixpkgs.nixlore.dev>
In-Reply-To: <264285.patch.e5d8ef3fa6a2@nixpkgs.nixlore.dev>
References: <264285@nixpkgs.nixlore.dev> <264285.patch.e5d8ef3fa6a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264285#discussion_r1390098862
X-GitHub-Login: iynaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/geist-font/package.nix b/pkgs/by-name/ge/geist-font/package.nix
> @@ -0,0 +1,28 @@
> +{ lib
> +, stdenvNoCC
> +, fetchFromGitHub
> +}:
> +
> +stdenvNoCC.mkDerivation rec {
> +  pname = "geist-font";
> +  version = "1.0.0";

1.0.1 has been released
