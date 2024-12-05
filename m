From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/services.tun2socks: init module
Date: Thu, 05 Dec 2024 07:47:46 +0000
Message-ID: <348055.rc1870837081@nixpkgs.nixlore.dev>
In-Reply-To: <348055.patch.7a44ed332ece@nixpkgs.nixlore.dev>
References: <348055@nixpkgs.nixlore.dev> <348055.patch.7a44ed332ece@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348055#discussion_r1870837081
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tun2socks.nix b/nixos/modules/services/networking/tun2socks.nix
> @@ -0,0 +1,99 @@
> [...]
> +let
> +  cfg = config.services.tun2socks;
> +  settingsFormat = pkgs.formats.yaml { };
> +in
> +{
> +  options = {
> +    services.tun2socks = {
> +      enable = lib.mkEnableOption "tun2socks daemon, allow to use proxies through virtual TUN interface.";

```suggestion
      enable = lib.mkEnableOption "tun2socks daemon, allow to use proxies through virtual TUN interface";
```
Final period is already added by the helper function
