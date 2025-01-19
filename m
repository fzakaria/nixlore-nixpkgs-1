From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octave: fix cross build
Date: Sun, 19 Jan 2025 11:50:49 +0000
Message-ID: <375025.rc1921536045@nixpkgs.nixlore.dev>
In-Reply-To: <375025.rc1921535454@nixpkgs.nixlore.dev>
References: <375025@nixpkgs.nixlore.dev> <375025.rc1921535454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375025#discussion_r1921536045
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/octave/default.nix b/pkgs/development/interpreters/octave/default.nix
> @@ -157,6 +161,7 @@ stdenv.mkDerivation (finalAttrs: {
>      ];
>    nativeBuildInputs =
>      [
> +      perl

Just checked my native and cross build outputs, they do not depend on perl. Removed from buildInputs.
