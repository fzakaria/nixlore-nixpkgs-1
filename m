From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yarr: 2.4 -> 2.5, nixos/yarr: init
Date: Tue, 22 Apr 2025 15:35:39 +0000
Message-ID: <393922.rc2054374445@nixpkgs.nixlore.dev>
In-Reply-To: <393922.patch.ba3fecf0ef5f@nixpkgs.nixlore.dev>
References: <393922@nixpkgs.nixlore.dev> <393922.patch.ba3fecf0ef5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393922#discussion_r2054374445
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/yarr.nix b/nixos/modules/services/misc/yarr.nix
> @@ -0,0 +1,120 @@
> [...]
> +
> +    authFilePath = mkOption {
> +      type = types.nullOr types.path;
> +      default = null;
> +      description = "Path to a file containing username:password. `null` means no authentication required to use the service.";
> +    };
> +
> +    databasePath = mkOption {

Does this option make sense? Why would I need to set it to something other than the default value?
