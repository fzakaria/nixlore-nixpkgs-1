From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/omnom: init module
Date: Thu, 21 Nov 2024 22:11:31 +0000
Message-ID: <357830.rc1852976959@nixpkgs.nixlore.dev>
In-Reply-To: <357830.rc1852369878@nixpkgs.nixlore.dev>
References: <357830@nixpkgs.nixlore.dev> <357830.rc1852369878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357830#discussion_r1852976959
X-GitHub-Login: eljamm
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

> Usually I'd have something like "Omnom, a webpage bookmarking and snapshotting service"

I think this is a nicer way of describing it. Thanks!
