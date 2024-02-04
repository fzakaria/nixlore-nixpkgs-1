From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-doc: 0.6.4 -> 0.6.5
Date: Sun, 04 Feb 2024 23:24:12 +0000
Message-ID: <286218.rc1477487683@nixpkgs.nixlore.dev>
In-Reply-To: <286218.rc1477185006@nixpkgs.nixlore.dev>
References: <286218@nixpkgs.nixlore.dev> <286218.rc1477185006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286218#discussion_r1477487683
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix-doc/default.nix b/pkgs/tools/package-management/nix-doc/default.nix
> @@ -2,13 +2,13 @@
> [...]
> +  version = "0.6.5";
>  
>    src = fetchFromGitHub {
>      rev = "v${version}";
>      owner = "lf-";
>      repo = "nix-doc";
> -    sha256 = "sha256-yL0oG0NiQ7OdGQ/kZxQbSbNphKapu5HBFNP5E2fVe+Y=";
> +    sha256 = "sha256-9cuNzq+CBA2jz0LkZb7lh/WISIlKklfovGBAbSo1Mgk=";

appreciate your sincerity ! I don't mind either way ( re hash migration )

there is this in nixpkgs manual https://nixos.org/manual/nixpkgs/stable/#compiling-rust-applications-with-cargo

> . cargoHash256 is used for traditional Nix SHA-256 hashes, such as the one in the example above. cargoHash should instead be used for [SRI](https://www.w3.org/TR/SRI/) hashes
