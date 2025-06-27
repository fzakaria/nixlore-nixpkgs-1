From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/corteza: init, nixosTests.corteza: init
Date: Fri, 27 Jun 2025 09:13:28 +0000
Message-ID: <420428.rc2171348037@nixpkgs.nixlore.dev>
In-Reply-To: <420428.patch.c721b7dfe981@nixpkgs.nixlore.dev>
References: <420428@nixpkgs.nixlore.dev> <420428.patch.c721b7dfe981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420428#discussion_r2171348037
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/corteza.nix b/nixos/modules/services/development/corteza.nix
> @@ -0,0 +1,44 @@
> [...]
> +  ...
> +}:
> +let
> +  cfg = config.services.corteza;
> +in
> +{
> +  options.services.corteza = {
> +    enable = lib.mkEnableOption "Corteza, a low-code platform";

It should be able to configure `port` and `openFirewall`
