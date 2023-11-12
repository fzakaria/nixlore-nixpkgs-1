From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bitwarden directory connector: init
Date: Sun, 12 Nov 2023 03:30:18 +0000
Message-ID: <265783.rc1390324070@nixpkgs.nixlore.dev>
In-Reply-To: <265783.r1726166098@nixpkgs.nixlore.dev>
References: <265783@nixpkgs.nixlore.dev> <265783.r1726166098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265783#discussion_r1390324070
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/bitwarden-directory-connector.nix b/nixos/modules/services/security/bitwarden-directory-connector.nix
> @@ -0,0 +1,346 @@
> [...]
> +  options.services.bitwarden_directory_connector = {
> +    enable = mkEnableOption "Bitwarden Directory Connector";
> +
> +    package = mkOption {
> +      type = types.package;
> +      default = pkgs.bitwarden-directory-connector;
> +      defaultText = literalExpression "pkgs.bitwarden-directory-connector";
> +      description = lib.mdDoc "Reference to the Ditwarden Directory Connector package";

Typo. `Bitwarden`, not `Ditwarden` :sweat_smile:
