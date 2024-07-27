From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protonup-rs: init 0.8.2
Date: Sat, 27 Jul 2024 14:06:51 +0000
Message-ID: <300714.rc1693963332@nixpkgs.nixlore.dev>
In-Reply-To: <300714.patch.701738af26f6@nixpkgs.nixlore.dev>
References: <300714@nixpkgs.nixlore.dev> <300714.patch.701738af26f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300714#discussion_r1693963332
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protonup-rs/package.nix b/pkgs/by-name/pr/protonup-rs/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  rustPlatform,
> +  fetchFromGitHub,
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "protonup-rs";
> +  version = "0.8.2";
> +  mainProgram = "protonup-rs";

`mainProgram` must be set in `meta`
