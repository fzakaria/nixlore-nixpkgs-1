From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trust-dns: rebrand as hickory-dns
Date: Tue, 24 Oct 2023 02:34:12 +0000
Message-ID: <262268.rc1369480359@nixpkgs.nixlore.dev>
In-Reply-To: <262268.rc1367678875@nixpkgs.nixlore.dev>
References: <262268@nixpkgs.nixlore.dev> <262268.rc1367678875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262268#discussion_r1369480359
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/hickory-dns.nix b/nixos/modules/services/networking/hickory-dns.nix
> @@ -126,23 +135,23 @@ in
> [...]
>        serviceConfig = {
>          ExecStart =
>          let
>            flags =  (lib.optional cfg.debug "--debug") ++ (lib.optional cfg.quiet "--quiet");
>            flagsStr = builtins.concatStringsSep " " flags;
>          in ''
> -          ${cfg.package}/bin/trust-dns --config ${configFile} ${flagsStr}
> +          ${cfg.package}/bin/hickory-dns --config ${configFile} ${flagsStr}

here's a PR which, if merged before the rebrand, would address this issue: <https://github.com/NixOS/nixpkgs/pull/263054>
