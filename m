From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] proton-ge-custom: init at 9-1
Date: Wed, 13 Mar 2024 14:45:42 +0000
Message-ID: <294532.rc1523395545@nixpkgs.nixlore.dev>
In-Reply-To: <294532.rc1523100306@nixpkgs.nixlore.dev>
References: <294532@nixpkgs.nixlore.dev> <294532.rc1523100306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294532#discussion_r1523395545
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-ge-custom/package.nix b/pkgs/by-name/pr/proton-ge-custom/package.nix
> @@ -0,0 +1,41 @@
> +{ lib
> +, stdenvNoCC
> +, fetchurl
> +, writeScript
> +}:
> +stdenvNoCC.mkDerivation (finalAttrs: {

I am not sure how to convert this derivation to runCommand without losing some of the fine-graining that we have. Could you give me some pointers for the conversion?

p.s. is stdenvNoCC.runCommand a thing? Is it not pkgs.runCommand?
