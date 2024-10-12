From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams: create the stdenv team
Date: Sat, 12 Oct 2024 00:22:40 +0000
Message-ID: <347959.rc1797506837@nixpkgs.nixlore.dev>
In-Reply-To: <347959.patch.4aa8864c1ef8@nixpkgs.nixlore.dev>
References: <347959@nixpkgs.nixlore.dev> <347959.patch.4aa8864c1ef8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347959#discussion_r1797506837
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/OWNERS b/ci/OWNERS
> @@ -49,10 +49,10 @@
> [...]
> -/pkgs/stdenv                                     @philiptaron
> -/pkgs/stdenv/generic                             @Ericson2314
> -/pkgs/stdenv/generic/check-meta.nix              @Ericson2314
> -/pkgs/stdenv/cross                               @Ericson2314
> +/pkgs/stdenv                                     @philiptaron @NixOS/stdenv
> +/pkgs/stdenv/generic                             @Ericson2314 @NixOS/stdenv
> +/pkgs/stdenv/generic/check-meta.nix              @Ericson2314 @NixOS/stdenv
> +/pkgs/stdenv/cross                               @Ericson2314 @NixOS/stdenv

Same with this, @philiptaron & @Ericson2314, do we want to mention members of the team, just the team, or both (leave as is)?
