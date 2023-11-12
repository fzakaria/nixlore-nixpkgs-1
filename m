From: "Silver-Golden" <Silver-Golden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bitwarden directory connector: init
Date: Sun, 12 Nov 2023 21:24:55 +0000
Message-ID: <265783.rc1390485352@nixpkgs.nixlore.dev>
In-Reply-To: <265783.rc1390324013@nixpkgs.nixlore.dev>
References: <265783@nixpkgs.nixlore.dev> <265783.rc1390324013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265783#discussion_r1390485352
X-GitHub-Login: Silver-Golden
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

Another functions I learnt about.  
It did make it much easier to work with.
