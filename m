From: "octodi" <octodi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nist-feed: init at 0-unstable-2024-01-20
Date: Fri, 02 Feb 2024 19:43:07 +0000
Message-ID: <284812.rc1476608990@nixpkgs.nixlore.dev>
In-Reply-To: <284812.rc1470110879@nixpkgs.nixlore.dev>
References: <284812@nixpkgs.nixlore.dev> <284812.rc1470110879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284812#discussion_r1476608990
X-GitHub-Login: octodi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nist-feed.nix b/nixos/modules/programs/nist-feed.nix
> @@ -0,0 +1,47 @@
> [...]
> +    programs.nist-feed = {
> +      enable = mkEnableOption (mdDoc "NIST Feed notifies you about the newest published CVEs.");
> +      package = mkPackageOption pkgs "nist-feed" { };
> +      arguments = mkOption {
> +        type = types.str;
> +        default = "-l -s CRITICAL";
> +        description = mdDoc ''lib.
> +          Arguments to provide to NIST-Feed.

Done
