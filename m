From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gamescope: 3.12.5 -> 3.13.19, refactor
Date: Fri, 12 Jan 2024 10:12:45 +0000
Message-ID: <280465.rc1450184499@nixpkgs.nixlore.dev>
In-Reply-To: <280465.rc1450178478@nixpkgs.nixlore.dev>
References: <280465@nixpkgs.nixlore.dev> <280465.rc1450178478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280465#discussion_r1450184499
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/gamescope/default.nix b/pkgs/applications/window-managers/gamescope/default.nix
> @@ -30,16 +26,18 @@
> [...]
> -    rev = "26757103dde8133bab432d172b8841df6bb48155";
> -    hash = "sha256-eet+FMRO2aBQJcCPOKNKGuQv5oDIrgdVPRO00c5gkL0=";
> +    repo = "GamescopeShaders";
> +    rev = "v0.1";
> +    hash = "sha256-gR1AeAHV/Kn4ntiEDUSPxASLMFusV6hgSGrTbMCBUZA=";
>    };
>  in
>  stdenv.mkDerivation {

Done.
