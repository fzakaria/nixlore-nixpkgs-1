From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polylux2pdfpc: init at 0.3.1
Date: Fri, 12 Jan 2024 16:05:26 +0000
Message-ID: <280525.rc1450648351@nixpkgs.nixlore.dev>
In-Reply-To: <280525.rc1450630706@nixpkgs.nixlore.dev>
References: <280525@nixpkgs.nixlore.dev> <280525.rc1450630706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280525#discussion_r1450648351
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/polylux2pdfpc/default.nix b/pkgs/tools/typesetting/polylux2pdfpc/default.nix
> @@ -0,0 +1,28 @@
> +{ lib, rustPlatform, fetchFromGitHub, nix-update-script }:
> +
> +let
> +  dirname = "pdfpc-extractor";
> +in
> +rustPlatform.buildRustPackage rec {
> +  pname = "polylux2pdfpc";
> +  version = "0.3.1";

> Thoughts?

Open an upstream issue.
