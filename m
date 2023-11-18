From: "Silver-Golden" <Silver-Golden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bitwarden directory connector: init
Date: Sat, 18 Nov 2023 23:29:19 +0000
Message-ID: <265783.rc1398286783@nixpkgs.nixlore.dev>
In-Reply-To: <265783.rc1398063138@nixpkgs.nixlore.dev>
References: <265783@nixpkgs.nixlore.dev> <265783.rc1398063138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265783#discussion_r1398286783
X-GitHub-Login: Silver-Golden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/bitwarden-directory-connector.nix b/nixos/modules/services/security/bitwarden-directory-connector.nix
> @@ -0,0 +1,327 @@
> [...]
> +  sync_data = builtins.toJSON cfg.sync;
> +in {
> +  imports = [];
> +
> +  options.services.bitwarden_directory_connector = {
> +    enable = mkEnableOption "Bitwarden Directory Connector";
> +
> +    package = mkOption {

done
