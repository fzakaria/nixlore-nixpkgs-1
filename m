From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qrencode: adopt, cleanup
Date: Mon, 23 Jun 2025 20:26:47 +0000
Message-ID: <418487.rc2162470526@nixpkgs.nixlore.dev>
In-Reply-To: <418487.rc2160202386@nixpkgs.nixlore.dev>
References: <418487@nixpkgs.nixlore.dev> <418487.rc2160202386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418487#discussion_r2162470526
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libajantv2/package.nix b/pkgs/by-name/li/libajantv2/package.nix
> @@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
>    src = fetchFromGitHub {
>      owner = "aja-video";
>      repo = "libajantv2";
> -    rev = "ntv2_${builtins.replaceStrings [ "." ] [ "_" ] version}";
> +    tag = "ntv2_${builtins.replaceStrings [ "." ] [ "_" ] version}";

this pr is for cleaning up qrencode, not libajantv2? editing another package seem out of scope.
