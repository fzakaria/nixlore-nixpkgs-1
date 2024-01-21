From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rainfuck-cli: init at 1.0.0
Date: Sun, 21 Jan 2024 18:22:26 +0000
Message-ID: <282655.rc1461037141@nixpkgs.nixlore.dev>
In-Reply-To: <282655.patch.12fb9ba041eb@nixpkgs.nixlore.dev>
References: <282655@nixpkgs.nixlore.dev> <282655.patch.12fb9ba041eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282655#discussion_r1461037141
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rainfuck-cli/package.nix b/pkgs/by-name/ra/rainfuck-cli/package.nix
> @@ -0,0 +1,26 @@
> +{ lib
> +, rustPlatform
> +, fetchFromGitLab
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "rainfuck-cli";
> +  version = "unstable-2024-01-20";

I guess this is supposed to be 1.0.0? https://gitlab.com/Oglo12/rainfuck-cli/-/commit/dc9a885ef7daa4e4a60133c6114e582378978a85
Maybe ask upstream.
