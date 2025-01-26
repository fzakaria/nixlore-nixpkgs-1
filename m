From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/homer: init
Date: Sun, 26 Jan 2025 19:22:18 +0000
Message-ID: <368594.rc1929847597@nixpkgs.nixlore.dev>
In-Reply-To: <368594.rc1901005996@nixpkgs.nixlore.dev>
References: <368594@nixpkgs.nixlore.dev> <368594.rc1901005996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368594#discussion_r1929847597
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

Do you plan on still implementing this? Would be fairly simple.
