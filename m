From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ripgrep: 14.0.2 -> 14.0.3
Date: Wed, 29 Nov 2023 16:43:16 +0000
Message-ID: <270926.rc1409585017@nixpkgs.nixlore.dev>
In-Reply-To: <270926.patch.0f91ab85e61a@nixpkgs.nixlore.dev>
References: <270926@nixpkgs.nixlore.dev> <270926.patch.0f91ab85e61a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270926#discussion_r1409585017
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/ripgrep/default.nix b/pkgs/tools/text/ripgrep/default.nix
> @@ -51,6 +51,7 @@ rustPlatform.buildRustPackage rec {
>    meta = with lib; {
>      description = "A utility that combines the usability of The Silver Searcher with the raw speed of grep";
>      homepage = "https://github.com/BurntSushi/ripgrep";
> +    changelog = "https://github.com/BurntSushi/ripgrep/releases/tag/${version}";

Nice!
