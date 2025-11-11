From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: add extraSecrets option
Date: Tue, 11 Nov 2025 20:41:13 +0000
Message-ID: <394136.rc2515726082@nixpkgs.nixlore.dev>
In-Reply-To: <394136.patch.e2cd70256a7b@nixpkgs.nixlore.dev>
References: <394136@nixpkgs.nixlore.dev> <394136.patch.e2cd70256a7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394136#discussion_r2515726082
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -383,6 +391,19 @@ in
>        '';
>        example = "/mnt/nextcloud-file";
>      };
> +    extraSecrets = lib.mkOption {

The other module I'm aware of that does this is forgejo and it calls this option `secrets`. Should we do the same?
Kinda unfortunate that this isn't covered in rfc42.
