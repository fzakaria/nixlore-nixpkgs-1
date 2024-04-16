From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grocy: 4.0.3 -> 4.2.0, build from sources
Date: Tue, 16 Apr 2024 17:15:14 +0000
Message-ID: <296686.rc1567707029@nixpkgs.nixlore.dev>
In-Reply-To: <296686.rc1566047620@nixpkgs.nixlore.dev>
References: <296686@nixpkgs.nixlore.dev> <296686.rc1566047620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296686#discussion_r1567707029
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/grocy.nix b/nixos/modules/services/web-apps/grocy.nix
> @@ -145,7 +145,7 @@ in {
>      services.nginx = {
>        enable = true;
>        virtualHosts."${cfg.hostName}" = mkMerge [
> -        { root = "${cfg.package}/public";
> +        { root = "${cfg.package}/share/php/grocy/public";

I adjusted the `installPhase` to avoid the change.
