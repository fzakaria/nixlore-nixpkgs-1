From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] collada2gltf: init at 2.1.5
Date: Thu, 24 Oct 2024 07:26:40 +0000
Message-ID: <272318.rc1814417418@nixpkgs.nixlore.dev>
In-Reply-To: <272318@nixpkgs.nixlore.dev>
References: <272318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272318#discussion_r1814417418
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/collada2gltf/default.nix b/pkgs/tools/misc/collada2gltf/default.nix
> @@ -0,0 +1,43 @@
> +{ fetchFromGitHub
> +, lib
> +, stdenv
> +, cmake
> +, ninja
> +}:
> +stdenv.mkDerivation rec {

New packages should be in pkgs/by-name
