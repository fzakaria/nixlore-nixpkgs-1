From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams: create the stdenv team
Date: Sun, 03 Nov 2024 02:45:13 +0000
Message-ID: <347959.rc1826891528@nixpkgs.nixlore.dev>
In-Reply-To: <347959.rc1797506837@nixpkgs.nixlore.dev>
References: <347959@nixpkgs.nixlore.dev> <347959.rc1797506837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347959#discussion_r1826891528
X-GitHub-Login: Ericson2314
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

Happy to be removed from both since I'm on the team!
