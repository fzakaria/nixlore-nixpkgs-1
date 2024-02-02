From: "octodi" <octodi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nist-feed: init at 0-unstable-2024-01-20
Date: Fri, 02 Feb 2024 19:28:53 +0000
Message-ID: <284812.rc1476585985@nixpkgs.nixlore.dev>
In-Reply-To: <284812.rc1470099994@nixpkgs.nixlore.dev>
References: <284812@nixpkgs.nixlore.dev> <284812.rc1470099994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284812#discussion_r1476585985
X-GitHub-Login: octodi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nist-feed.nix b/nixos/modules/programs/nist-feed.nix
> @@ -0,0 +1,47 @@
> [...]
> +in
> +{
> +  options = {
> +    programs.nist-feed = {
> +      enable = mkEnableOption (mdDoc "NIST Feed notifies you about the newest published CVEs.");
> +      package = mkPackageOption pkgs "nist-feed" { };
> +      arguments = mkOption {
> +        type = types.str;

[Done!!](https://github.com/NixOS/nixpkgs/pull/284812/commits/7af570531d8ccb77db2ea6fef0a92c0e9c85d7ad)
