From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: add guiPasswordFile option
Date: Fri, 08 Mar 2024 07:36:46 +0000
Message-ID: <290485.rc1517334714@nixpkgs.nixlore.dev>
In-Reply-To: <290485.patch.61015ad8032c@nixpkgs.nixlore.dev>
References: <290485@nixpkgs.nixlore.dev> <290485.patch.61015ad8032c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290485#discussion_r1517334714
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
> @@ -167,7 +174,13 @@ in {
> [...]
>          '';
>        };
> -
> +      guiPasswordFile = mkOption{
> +        type = types.nullOr types.str;
> +        default = null;
> +        description = mdDoc ''
> +          Path to file containing the plaintext password for Syncthing's gui.

gui -> GUI.
