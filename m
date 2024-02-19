From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vikunja: 0.22.1 -> 0.23.0
Date: Mon, 19 Feb 2024 22:14:35 +0000
Message-ID: <289961.rc1495053701@nixpkgs.nixlore.dev>
In-Reply-To: <289961.rc1495046270@nixpkgs.nixlore.dev>
References: <289961@nixpkgs.nixlore.dev> <289961.rc1495046270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289961#discussion_r1495053701
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/vikunja.nix b/nixos/modules/services/web-apps/vikunja.nix
> @@ -124,10 +123,6 @@ in {
>      services.nginx.virtualHosts."${cfg.frontendHostname}" = mkIf cfg.setupNginx {

Probably right, as it's now very easy to setup.
