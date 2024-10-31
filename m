From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/taler: init module
Date: Thu, 31 Oct 2024 21:58:20 +0000
Message-ID: <332699.rc1825218331@nixpkgs.nixlore.dev>
In-Reply-To: <332699@nixpkgs.nixlore.dev>
References: <332699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332699#discussion_r1825218331
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/libeufin/common.nix b/nixos/modules/services/libeufin/common.nix
> @@ -0,0 +1,161 @@
> [...]
> +}:
> +{
> +  options.services.libeufin.${libeufinComponent} = {
> +    enable = lib.mkEnableOption "libeufin core banking system and web interface";
> +    package = lib.mkPackageOption pkgs "libeufin" { };
> +    debug = lib.mkEnableOption "debug logging";
> +    # TODO: find a better way to
> +    openFirewall = lib.mkEnableOption "Open ports in the firewall";

This is an incomprehensible comment left over from my review patch. What I meant is that the resulting doccomment for `openFirewall` is `Whether to Open ports in the firewall.`. I was thinking maybe it should be worded better. At the very least the first letter should be lowercased.
