From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking: allow users to override FQDN
Date: Tue, 15 Apr 2025 16:29:23 +0000
Message-ID: <391522.rc2045032040@nixpkgs.nixlore.dev>
In-Reply-To: <391522.rc2044004591@nixpkgs.nixlore.dev>
References: <391522@nixpkgs.nixlore.dev> <391522.rc2044004591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391522#discussion_r2045032040
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
> @@ -483,7 +483,6 @@ in
>      };
>  
>      networking.fqdn = mkOption {
> -      readOnly = true;
>        type = types.str;
>        default = if (cfg.hostName != "" && cfg.domain != null)
>          then "${cfg.hostName}.${cfg.domain}"

Done 👍
