From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bitwarden directory connector: init
Date: Wed, 08 Nov 2023 07:49:48 +0000
Message-ID: <265783.rc1386141390@nixpkgs.nixlore.dev>
In-Reply-To: <265783.r1719592643@nixpkgs.nixlore.dev>
References: <265783@nixpkgs.nixlore.dev> <265783.r1719592643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265783#discussion_r1386141390
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/bitwarden-directory-connector.nix b/nixos/modules/services/security/bitwarden-directory-connector.nix
> @@ -0,0 +1,336 @@
> [...]
> +      ${optionalString cfg.sync.groups.enable ''
> +      "groupPath": "${cfg.sync.groups.path}",
> +      "groupObjectClass": "${cfg.sync.groups.objectClass}",
> +      "groupNameAttribute": "${cfg.sync.groups.nameAttribute}",
> +      "groupFilter": "${cfg.sync.groups.filter}",
> +    ''}
> +
> +      "interval": 5

Why is this not configurable? Is this every 5 seconds/minutes/hours/..?
