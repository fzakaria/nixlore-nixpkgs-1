From: "shokerplz" <shokerplz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cloudflare-ddns: init at 1.15.1
Date: Sun, 14 Sep 2025 23:08:34 +0000
Message-ID: <394668.rc2347631610@nixpkgs.nixlore.dev>
In-Reply-To: <394668.rc2342561591@nixpkgs.nixlore.dev>
References: <394668@nixpkgs.nixlore.dev> <394668.rc2342561591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394668#discussion_r2347631610
X-GitHub-Login: shokerplz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/cloudflare-ddns.nix b/nixos/modules/services/networking/cloudflare-ddns.nix
> @@ -0,0 +1,327 @@
> [...]
> +  formatList = l: lib.concatStringsSep "," l;
> +  formatDuration = d: d.String;
> +in
> +{
> +  options.services.cloudflare-ddns = {
> +    enable = lib.mkEnableOption "Cloudflare Dynamic DNS service";
> +
> +    package = lib.mkPackageOption {

Yep done
