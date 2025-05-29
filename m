From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] androidenv: fix autoupdate and custom XMLs
Date: Thu, 29 May 2025 08:03:00 +0000
Message-ID: <411999.rc2113434764@nixpkgs.nixlore.dev>
In-Reply-To: <411999.patch.8bd119929d9a@nixpkgs.nixlore.dev>
References: <411999@nixpkgs.nixlore.dev> <411999.patch.8bd119929d9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411999#discussion_r2113434764
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/test-suite.nix b/pkgs/development/mobile/androidenv/test-suite.nix
> @@ -18,6 +18,7 @@ let
>  in
>  stdenv.mkDerivation {
>    name = "androidenv-test-suite";
> +  version = "1";

https://nixpkgs-update-logs.nix-community.org/androidenv.test-suite/2025-05-24.log
