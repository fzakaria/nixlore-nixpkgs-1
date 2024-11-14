From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/soteria: init module
Date: Thu, 14 Nov 2024 15:34:03 +0000
Message-ID: <355924.rc1842432845@nixpkgs.nixlore.dev>
In-Reply-To: <355924.rc1842428001@nixpkgs.nixlore.dev>
References: <355924@nixpkgs.nixlore.dev> <355924.rc1842428001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355924#discussion_r1842432845
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/soteria.nix b/nixos/modules/security/soteria.nix
> @@ -0,0 +1,48 @@
> [...]
> +  cfg = config.security.soteria;
> +in
> +{
> +  options.security.soteria = {
> +    enable = lib.mkEnableOption null // {
> +      description = ''
> +        Whether to enable Soteria,
> +          Polkit authentication agent for any desktop environment.

Nixfmt-rfc-style did that 🤦
