From: "jbgi" <jbgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Gancio service fixes
Date: Tue, 10 Sep 2024 09:39:15 +0000
Message-ID: <340782.rc1751620465@nixpkgs.nixlore.dev>
In-Reply-To: <340782.rc1751587070@nixpkgs.nixlore.dev>
References: <340782@nixpkgs.nixlore.dev> <340782.rc1751587070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340782#discussion_r1751620465
X-GitHub-Login: jbgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/gancio.nix b/nixos/modules/services/web-apps/gancio.nix
> @@ -54,24 +54,20 @@ in
> [...]
> -              example = "::";
> -              description = ''
> -                The address (IPv4, IPv6 or DNS) for the gancio server to listen on.
> -              '';
> -            };
> -            port = mkOption {
> -              type = types.port;
> -              default = 13120;

is it necessary? gancio module was merged in master 2 days ago.
