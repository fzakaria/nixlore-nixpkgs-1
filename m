From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-3ds: init at 0.1.3
Date: Wed, 25 Dec 2024 07:51:59 +0000
Message-ID: <367583.rc1897178215@nixpkgs.nixlore.dev>
In-Reply-To: <367583.rc1895558584@nixpkgs.nixlore.dev>
References: <367583@nixpkgs.nixlore.dev> <367583.rc1895558584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367583#discussion_r1897178215
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-3ds/package.nix b/pkgs/by-name/ca/cargo-3ds/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  rustPlatform,
> +  fetchFromGitHub,
> +}:
> +rustPlatform.buildRustPackage rec {
> +  pname = "cargo-3ds";
> +  version = "0.1.3";
> +
> +  src = fetchFromGitHub {

Hopefully is will. But you should check that it indeed does. For example, but specifying an older version and allowing the update script, through running `nix run nixpkgs#nix-update -- cargo-3ds`, and see that it used the update script and updated the package to 0.1.3.
