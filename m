From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texpresso: init at 0-unstable-2024-03-24
Date: Tue, 26 Mar 2024 12:22:48 +0000
Message-ID: <299168.rc1539124417@nixpkgs.nixlore.dev>
In-Reply-To: <299168.rc1539118963@nixpkgs.nixlore.dev>
References: <299168@nixpkgs.nixlore.dev> <299168.rc1539118963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299168#discussion_r1539124417
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texpresso/tectonic.nix b/pkgs/tools/typesetting/tex/texpresso/tectonic.nix
> @@ -0,0 +1,19 @@
> +{ tectonic-unwrapped, fetchFromGitHub }:
> +tectonic-unwrapped.override (old: {

I tried that first, but it doesn't work because of the way `buildRustPackage` works:
https://discourse.nixos.org/t/is-it-possible-to-override-cargosha256-in-buildrustpackage/4393/3
