From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bitwarden directory connector: init
Date: Sun, 12 Nov 2023 03:29:08 +0000
Message-ID: <265783.rc1390324013@nixpkgs.nixlore.dev>
In-Reply-To: <265783.r1726166098@nixpkgs.nixlore.dev>
References: <265783@nixpkgs.nixlore.dev> <265783.r1726166098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265783#discussion_r1390324013
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/bitwarden-directory-connector.nix b/nixos/modules/services/security/bitwarden-directory-connector.nix
> @@ -0,0 +1,346 @@
> [...]
> +      "groupObjectClass": "${cfg.sync.groups.objectClass}",
> +      "groupNameAttribute": "${cfg.sync.groups.nameAttribute}",
> +      "groupFilter": "${cfg.sync.groups.filter}",
> +    ''}
> +
> +      "interval": 5
> +    }
> +  '';

This all seems like it would be much more robust with `builtins.toJSON`
