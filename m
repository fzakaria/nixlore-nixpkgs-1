From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pakku: Add package
Date: Fri, 28 Mar 2025 00:34:57 +0000
Message-ID: <389959.rc2017757009@nixpkgs.nixlore.dev>
In-Reply-To: <389959.patch.b6e444efa60a@nixpkgs.nixlore.dev>
References: <389959@nixpkgs.nixlore.dev> <389959.patch.b6e444efa60a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389959#discussion_r2017757009
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pakku/package.nix b/pkgs/by-name/pa/pakku/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +  jre,
> +}:
> +let
> +  pname = "pakku";
> +  version = "0.26.0";
> +
> +in
> +stdenv.mkDerivation {

consider switching to finalAttrs to make overriding easier #315337
