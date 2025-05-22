From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] defold-gdc: init at 1.10.1
Date: Thu, 22 May 2025 03:20:08 +0000
Message-ID: <409001.rc2101542523@nixpkgs.nixlore.dev>
In-Reply-To: <409001.patch.e8df9c4db4a3@nixpkgs.nixlore.dev>
References: <409001@nixpkgs.nixlore.dev> <409001.patch.e8df9c4db4a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409001#discussion_r2101542523
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/defold-gdc/package.nix b/pkgs/by-name/de/defold-gdc/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  libXi,
> +}:
> +stdenv.mkDerivation rec {
> +  pname = "defold-gdc";
> +  version = "1.10.1";
> +
> +  src = fetchurl {
> +    url = "https://github.com/defold/defold/releases/download/${version}/gdc-linux";

why aren't we building from source?
