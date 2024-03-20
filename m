From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactor tailscale nginx-auth module
Date: Wed, 20 Mar 2024 08:50:55 +0000
Message-ID: <293954.rc1531697160@nixpkgs.nixlore.dev>
In-Reply-To: <293954.patch.3cf6c4ddb3e9@nixpkgs.nixlore.dev>
References: <293954@nixpkgs.nixlore.dev> <293954.patch.3cf6c4ddb3e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293954#discussion_r1531697160
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tailscale-auth.nix b/nixos/modules/services/networking/tailscale-auth.nix
> @@ -0,0 +1,115 @@
> [...]
> +    mkPackageOptionMD
> +    types
> +    ;
> +  cfg = config.services.tailscaleAuth;
> +in
> +{
> +  options.services.tailscaleAuth = {
> +    enable = mkEnableOption (mdDoc "Enable tailscale.nginx-auth, to authenticate nginx users via tailscale.");

While the program is still called 'tailscale.nginx-auth', I guess the rest of the message shouldn't refer to nginx anymore?
