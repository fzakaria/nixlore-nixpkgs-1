From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bitwarden directory connector: init
Date: Mon, 06 Nov 2023 19:57:26 +0000
Message-ID: <265783.rc1383903213@nixpkgs.nixlore.dev>
In-Reply-To: <265783.r1716125323@nixpkgs.nixlore.dev>
References: <265783@nixpkgs.nixlore.dev> <265783.r1716125323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265783#discussion_r1383903213
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/bitwarden-directory-connector.nix b/nixos/modules/services/security/bitwarden-directory-connector.nix
> @@ -0,0 +1,339 @@
> [...]
> +        default = false;
> +        description =
> +          lib.mdDoc "Remove and re-add users/groups, See https://bitwarden.com/help/user-group-filters/#overwriting-syncs for more details.";
> +      };
> +      largeImport = mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = lib.mdDoc "Enable if you ar syncing more than 2000 users/groups.";

```suggestion
        description = lib.mdDoc "Enable if you are syncing more than 2000 users/groups.";
```
