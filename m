From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apio-udev-rules: init at 0.9.5
Date: Thu, 06 Mar 2025 02:51:53 +0000
Message-ID: <387452.rc1982607550@nixpkgs.nixlore.dev>
In-Reply-To: <387452.patch.16b7eee5f05d@nixpkgs.nixlore.dev>
References: <387452@nixpkgs.nixlore.dev> <387452.patch.16b7eee5f05d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387452#discussion_r1982607550
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apio-udev-rules/package.nix b/pkgs/by-name/ap/apio-udev-rules/package.nix
> @@ -0,0 +1,35 @@
> +{
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +}:
> +
> +stdenv.mkDerivation rec {

Please use the new finalattrs pattern.
