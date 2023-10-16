From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add auto-epp-go
Date: Mon, 16 Oct 2023 08:27:51 +0000
Message-ID: <261156.rc1360305708@nixpkgs.nixlore.dev>
In-Reply-To: <261156.patch.f11793a088a8@nixpkgs.nixlore.dev>
References: <261156@nixpkgs.nixlore.dev> <261156.patch.f11793a088a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261156#discussion_r1360305708
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/auto-epp-go/default.nix b/pkgs/tools/system/auto-epp-go/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, lib, buildGoPackage, fetchFromGitHub }:
> +
> +buildGoPackage rec {

`buildGoPackage` is for build go packages pre modules use `buildGoModule` instead
https://nixos.org/manual/nixpkgs/stable/#ssec-go-legacy
