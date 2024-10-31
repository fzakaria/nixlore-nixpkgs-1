From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rsdkv5: init at 8278952
Date: Thu, 31 Oct 2024 13:18:19 +0000
Message-ID: <308191.rc1824441038@nixpkgs.nixlore.dev>
In-Reply-To: <308191.patch.f2a0a5d41e8f@nixpkgs.nixlore.dev>
References: <308191@nixpkgs.nixlore.dev> <308191.patch.f2a0a5d41e8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308191#discussion_r1824441038
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rs/rsdkv5/package.nix b/pkgs/by-name/rs/rsdkv5/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +, libXScrnSaver
> +, libXi
> +, libXfixes
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "RSDKv5";
> +  version = lib.strings.substring 0 7 src.rev;

There are tagged releases upstream.
