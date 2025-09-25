From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goframe-gf: init at 2.9.3
Date: Thu, 25 Sep 2025 03:34:34 +0000
Message-ID: <402425.rc2377602246@nixpkgs.nixlore.dev>
In-Reply-To: <402425.r3265494796@nixpkgs.nixlore.dev>
References: <402425@nixpkgs.nixlore.dev> <402425.r3265494796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402425#discussion_r2377602246
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goframe-cli/package.nix b/pkgs/by-name/go/goframe-cli/package.nix
> @@ -0,0 +1,41 @@
> +{
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +}:
> +
> +buildGoModule rec {
> +  pname = "gf";

The attribute name should match the `pname` if possible. Please review the [package naming guidelines](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming):
- It _should_ be identical to the upstream package name.
- It _must_ not contain uppercase letters.
