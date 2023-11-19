From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bitwarden directory connector: init
Date: Sun, 19 Nov 2023 05:32:54 +0000
Message-ID: <265783.rc1398326817@nixpkgs.nixlore.dev>
In-Reply-To: <265783.r1738544963@nixpkgs.nixlore.dev>
References: <265783@nixpkgs.nixlore.dev> <265783.r1738544963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265783#discussion_r1398326817
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/bitwarden-directory-connector.nix b/nixos/modules/services/security/bitwarden-directory-connector.nix
> @@ -0,0 +1,304 @@
> [...]
> +  options.services.bitwarden-directory-connector = {
> +    enable = mkEnableOption "Bitwarden Directory Connector";
> +
> +    package = mkPackageOption pkgs "bitwarden-directory-connector" {};
> +
> +    domain = mkOption {
> +      type = types.str;
> +      description = lib.mdDoc "The domain the Bitwarden/Vaultwarden is accessable on.";

```suggestion
      description = lib.mdDoc "The domain the Bitwarden/Vaultwarden is accessible on.";
```
Spelling.
