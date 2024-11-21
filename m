From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/omnom: init module
Date: Thu, 21 Nov 2024 15:35:57 +0000
Message-ID: <357830.rc1852369878@nixpkgs.nixlore.dev>
In-Reply-To: <357830.patch.08cf9f301f9e@nixpkgs.nixlore.dev>
References: <357830@nixpkgs.nixlore.dev> <357830.patch.08cf9f301f9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357830#discussion_r1852369878
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/omnom.nix b/nixos/modules/services/misc/omnom.nix
> @@ -0,0 +1,178 @@
> [...]
> +
> +  # Run the service as a dynamic user if the user and group have not been set
> +  isDynamicUser = with cfg; (user == "omnom") && (group == "omnom");
> +in
> +{
> +  options = {
> +    services.omnom = {
> +      enable = lib.mkEnableOption "the omnom webpage bookmarking and snapshotting service.";

Please drop the . and leading "the" from the end of this and all other descriptions.
