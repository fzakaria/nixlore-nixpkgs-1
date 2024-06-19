From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sof-tools: init at 2.9
Date: Wed, 19 Jun 2024 11:15:55 +0000
Message-ID: <320704.rc1645969998@nixpkgs.nixlore.dev>
In-Reply-To: <320704.rc1644647903@nixpkgs.nixlore.dev>
References: <320704@nixpkgs.nixlore.dev> <320704.rc1644647903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320704#discussion_r1645969998
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sof-tools/package.nix b/pkgs/by-name/so/sof-tools/package.nix
> @@ -0,0 +1,26 @@
> +{ pkgs, lib, cmake, alsa-lib }:
> +
> +pkgs.stdenv.mkDerivation rec {

Oh right, thanks! It's been a couple years since I contributed to nixos :)
