From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] presenterm: init at 0.2.0
Date: Wed, 18 Oct 2023 21:15:38 +0000
Message-ID: <261909.rc1364549953@nixpkgs.nixlore.dev>
In-Reply-To: <261909.rc1364527120@nixpkgs.nixlore.dev>
References: <261909@nixpkgs.nixlore.dev> <261909.rc1364527120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261909#discussion_r1364549953
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/presenterm/package.nix b/pkgs/by-name/pr/presenterm/package.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "presenterm";
> +  version = "0.2.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "mfontanini";
> +    repo = pname;

@eclairevoyant - not sure on this suggestion, as it is by example from the [/languages-frameworks/rust.section.md](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/rust.section.md#buildrustpackage-compiling-rust-applications-with-cargo-compiling-rust-applications-with-cargo)
