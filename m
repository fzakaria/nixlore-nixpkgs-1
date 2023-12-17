From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rye: 0.15.2 -> 0.16.0
Date: Sun, 17 Dec 2023 21:24:02 +0000
Message-ID: <274846.rc1429277288@nixpkgs.nixlore.dev>
In-Reply-To: <274846.rc1429058524@nixpkgs.nixlore.dev>
References: <274846@nixpkgs.nixlore.dev> <274846.rc1429058524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274846#discussion_r1429277288
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rye/default.nix b/pkgs/development/tools/rye/default.nix
> @@ -56,6 +56,7 @@ rustPlatform.buildRustPackage rec {
>    meta = with lib; {
>      description = "A tool to easily manage python dependencies and environments";
>      homepage = "https://github.com/mitsuhiko/rye";
> +    changelog = "https://github.com/mitsuhiko/rye/releases/tag/${version}";

Thank you for the suggestion.
I think that the GH release page is better because it has more info (mention of new contributors + possibility to check the diff).
Hence I propose to keep it this way.
