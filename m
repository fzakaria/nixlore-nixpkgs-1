From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grocy: 4.0.3 -> 4.2.0, build from sources
Date: Mon, 15 Apr 2024 21:03:45 +0000
Message-ID: <296686.rc1566436484@nixpkgs.nixlore.dev>
In-Reply-To: <296686.rc1566047620@nixpkgs.nixlore.dev>
References: <296686@nixpkgs.nixlore.dev> <296686.rc1566047620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296686#discussion_r1566436484
X-GitHub-Login: Shawn8901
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

>  it should be merged in two days, if I understand correctly; see #303285)

quite sure that grocy is not [release critical](https://nixos.github.io/release-wiki/Release-Critical-Packages.html), so should be okay till 1st of may then.
