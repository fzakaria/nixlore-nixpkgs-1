From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphql-inspector: init at 5.0.7
Date: Sun, 28 Sep 2025 07:11:00 +0000
Message-ID: <361574.rc2384776141@nixpkgs.nixlore.dev>
In-Reply-To: <361574.patch.568972716244@nixpkgs.nixlore.dev>
References: <361574@nixpkgs.nixlore.dev> <361574.patch.568972716244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361574#discussion_r2384776141
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/aliases.nix b/pkgs/development/node-packages/aliases.nix
> @@ -109,6 +109,7 @@ mapAliases {
>    grammarly-languageserver = throw "grammarly-languageserver was removed because it requires EOL Node.js 16"; # added 2024-07-15
>    inherit (pkgs) graphite-cli; # added 2024-01-25
>    inherit (pkgs) graphqurl; # added 2023-08-19
> +  inherit (pkgs) graphql-inspector; # added 2024-12-03

Please do not add alias here
