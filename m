From: "NukaDuka" <NukaDuka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-pve-exporter: 2.3.0 -> 3.2.1
Date: Tue, 23 Jan 2024 05:53:17 +0000
Message-ID: <282963.rc1462756970@nixpkgs.nixlore.dev>
In-Reply-To: <282963.rc1462669947@nixpkgs.nixlore.dev>
References: <282963@nixpkgs.nixlore.dev> <282963.rc1462669947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282963#discussion_r1462756970
X-GitHub-Login: NukaDuka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/pve.nix b/nixos/modules/services/monitoring/prometheus/exporters/pve.nix
> @@ -45,6 +45,26 @@ in
> [...]
>      };
>  
> +    server = {
> +      keyFile = mkOption {
> +        type = with types; nullOr path;
> +        default = null;
> +        example = "/var/lib/prometheus-pve-exporter/privkey.key";
> +        description = lib.mdDoc ''

Oh, good to know, thanks.
