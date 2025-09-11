From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cloudflare-ddns: init at 1.15.1
Date: Thu, 11 Sep 2025 23:19:35 +0000
Message-ID: <394668.rc2342561591@nixpkgs.nixlore.dev>
In-Reply-To: <394668.patch.9007662fd02c@nixpkgs.nixlore.dev>
References: <394668@nixpkgs.nixlore.dev> <394668.patch.9007662fd02c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394668#discussion_r2342561591
X-GitHub-Login: SuperSandro2000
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

Please use lib.mkPackageOption
