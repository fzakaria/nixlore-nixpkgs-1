From: "pathob" <pathob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omada-software-controller: init at 6.3.0.45
Date: Mon, 24 Aug 2026 05:13:36 +0000
Message-ID: <345652.rc3840849967@nixpkgs.nixlore.dev>
In-Reply-To: <345652.rc2255628686@nixpkgs.nixlore.dev>
References: <345652@nixpkgs.nixlore.dev> <345652.rc2255628686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345652#discussion_r3840849967
X-GitHub-Login: pathob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/omada.nix b/nixos/modules/services/networking/omada.nix
> @@ -0,0 +1,109 @@
> [...]
> +    networking.firewall = lib.mkIf cfg.openFirewall {
> +      allowedUDPPorts = [
> +        19810 # discovery port
> +        29810 # discovery port
> +      ];
> +      allowedTCPPorts = [
> +        8043 # web port
> +        8088 # web port

Addressed, thank you
