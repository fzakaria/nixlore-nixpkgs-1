From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yarr: 2.4 -> 2.5, nixos/yarr: init
Date: Tue, 22 Apr 2025 16:35:04 +0000
Message-ID: <393922.rc2054469220@nixpkgs.nixlore.dev>
In-Reply-To: <393922.rc2054374445@nixpkgs.nixlore.dev>
References: <393922@nixpkgs.nixlore.dev> <393922.rc2054374445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393922#discussion_r2054469220
X-GitHub-Login: christoph-heiss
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

An option like this is present for most services which have databases - you can also specify a full path here. Personally I don't need it (either), I just added it as more of a convention. 

No hard feelings tho - if you think it can be dropped, I can happily do that.
