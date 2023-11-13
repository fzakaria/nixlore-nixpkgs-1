From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bitwarden directory connector: init
Date: Mon, 13 Nov 2023 01:26:35 +0000
Message-ID: <265783.rc1390546922@nixpkgs.nixlore.dev>
In-Reply-To: <265783.rc1390535909@nixpkgs.nixlore.dev>
References: <265783@nixpkgs.nixlore.dev> <265783.rc1390535909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265783#discussion_r1390546922
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/bitwarden-directory-connector.nix b/nixos/modules/services/security/bitwarden-directory-connector.nix
> @@ -0,0 +1,343 @@
> [...]
> +      default = "*:0,15,30,45";
> +      description = lib.mdDoc "When to run the connector, OnCalendar syntax.";
> +    };
> +
> +    ldap = mkOption {
> +      description = lib.mdDoc "Options to configurate LDAP.";
> +      type = types.submodule {
> +        freeformType = semanticConfType;

It's not a restrictive enough type. What went wrong with my suggestions?
