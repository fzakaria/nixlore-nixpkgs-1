From: "KSJ2000" <KSJ2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srec2bin: init at 1.51
Date: Tue, 14 Jan 2025 07:36:50 +0000
Message-ID: <370834.rc1914369130@nixpkgs.nixlore.dev>
In-Reply-To: <370834.rc1913632663@nixpkgs.nixlore.dev>
References: <370834@nixpkgs.nixlore.dev> <370834.rc1913632663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370834#discussion_r1914369130
X-GitHub-Login: KSJ2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sr/srec2bin/package.nix b/pkgs/by-name/sr/srec2bin/package.nix
> @@ -0,0 +1,28 @@
> +{
> +  fetchFromGitHub,
> +  lib,
> +  stdenv,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "srec";

Oops. Missed that. What would happen in the case where a mistake like this would make it through? Like, how would it affect the package? since nixpkgs-review builds srec2bin, not srec
