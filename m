From: "Silver-Golden" <Silver-Golden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bitwarden directory connector: init
Date: Sun, 19 Nov 2023 00:09:30 +0000
Message-ID: <265783.rc1398291962@nixpkgs.nixlore.dev>
In-Reply-To: <265783.rc1398061317@nixpkgs.nixlore.dev>
References: <265783@nixpkgs.nixlore.dev> <265783.rc1398061317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265783#discussion_r1398291962
X-GitHub-Login: Silver-Golden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/bitwarden-directory-connector.nix b/nixos/modules/services/security/bitwarden-directory-connector.nix
> @@ -0,0 +1,327 @@
> [...]
> +  config = mkIf cfg.enable {
> +    users.groups."${cfg.user}" = {};
> +
> +    users.users."${cfg.user}" = {
> +      createHome = true;
> +      isSystemUser = true;
> +      home = "${cfg.directory}";
> +      group = "${cfg.user}";

Done
