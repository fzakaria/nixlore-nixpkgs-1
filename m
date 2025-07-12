From: "make-42" <make-42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packet: add programs entry for enabling nautilus integration
Date: Sat, 12 Jul 2025 21:22:20 +0000
Message-ID: <416710.rc2202923372@nixpkgs.nixlore.dev>
In-Reply-To: <416710.rc2187367920@nixpkgs.nixlore.dev>
References: <416710@nixpkgs.nixlore.dev> <416710.rc2187367920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416710#discussion_r2202923372
X-GitHub-Login: make-42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/packet.nix b/nixos/modules/programs/packet.nix
> @@ -0,0 +1,22 @@
> [...]
> +  options = {
> +    programs.packet.enable = lib.mkEnableOption "the Packet Quick Share client for Linux";
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    environment.systemPackages = [
> +      pkgs.packet
> +      pkgs.nautilus-python

sure
