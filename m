From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/homer: init
Date: Thu, 02 Jan 2025 15:44:26 +0000
Message-ID: <368594.rc1901005996@nixpkgs.nixlore.dev>
In-Reply-To: <368594.patch.4cff6cd191f1@nixpkgs.nixlore.dev>
References: <368594@nixpkgs.nixlore.dev> <368594.patch.4cff6cd191f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368594#discussion_r1901005996
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/homer.nix b/nixos/modules/services/web-apps/homer.nix
> @@ -0,0 +1,197 @@
> [...]
> +in
> +{
> +  options.services.homer = {
> +    enable = lib.mkEnableOption ''
> +      A dead simple static HOMepage for your servER to keep your services on hand, from a simple yaml configuration file.
> +    '';
> +
> +    virtualHost = {

A `location` (or something like `subPath`) option would be great, for serving homer on a subdirectory path.
