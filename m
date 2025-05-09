From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oci2git: init at 0.1.4
Date: Fri, 09 May 2025 17:05:17 +0000
Message-ID: <405014.rc2082120116@nixpkgs.nixlore.dev>
In-Reply-To: <405014.patch.506a3ffeedf7@nixpkgs.nixlore.dev>
References: <405014@nixpkgs.nixlore.dev> <405014.patch.506a3ffeedf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405014#discussion_r2082120116
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oc/oci2git/package.nix b/pkgs/by-name/oc/oci2git/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  openssl,
> +  pkg-config,
> +  rustPlatform,
> +}:
> +
> +rustPlatform.buildRustPackage {
> +  pname = "oci2git";
> +  version = "0.1.3";

0.1.4 has been released
