From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] horcrux: init at unstable-2023-09-19
Date: Wed, 01 May 2024 11:30:55 +0000
Message-ID: <307856.rc1586207124@nixpkgs.nixlore.dev>
In-Reply-To: <307856.rc1585892166@nixpkgs.nixlore.dev>
References: <307856@nixpkgs.nixlore.dev> <307856.rc1585892166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307856#discussion_r1586207124
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/horcrux/package.nix b/pkgs/by-name/ho/horcrux/package.nix
> @@ -0,0 +1,23 @@
> +{ lib, buildGoModule, fetchFromGitHub }:
> +
> +buildGoModule rec {
> +  pname = "horcrux";
> +  version = "0-unstable-2023-09-19";

Interesting, @OPNA2608… Thanks for chiming in on this! I only checked the [releases](https://github.com/jesseduffield/horcrux/releases).
