From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srec2bin: init at 1.51
Date: Mon, 13 Jan 2025 18:25:15 +0000
Message-ID: <370834.rc1913632649@nixpkgs.nixlore.dev>
In-Reply-To: <370834.patch.62bcaff544db@nixpkgs.nixlore.dev>
References: <370834@nixpkgs.nixlore.dev> <370834.patch.62bcaff544db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370834#discussion_r1913632649
X-GitHub-Login: felbinger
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

Shouldn't this be `srec2bin`?
