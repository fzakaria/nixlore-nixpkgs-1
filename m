From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/goatcounter: init
Date: Wed, 24 Jul 2024 15:24:27 +0000
Message-ID: <327184.rc1690015831@nixpkgs.nixlore.dev>
In-Reply-To: <327184.patch.aebb3d347467@nixpkgs.nixlore.dev>
References: <327184@nixpkgs.nixlore.dev> <327184.patch.aebb3d347467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327184#discussion_r1690015831
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/goatcounter.nix b/nixos/modules/services/web-apps/goatcounter.nix
> @@ -0,0 +1,80 @@
> [...]
> +  stateDir = "goatcounter";
> +in
> +
> +{
> +  options = {
> +    services.goatcounter = {
> +      enable = lib.mkEnableOption "goatcounter";
> +

a bit more description would be nice, like
`goatcounter, a service to easily track web analytics`
