From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] orthanc: init at 1.12.6, nixos/orthanc: init
Date: Sun, 16 Mar 2025 17:35:36 +0000
Message-ID: <385329.rc1997668550@nixpkgs.nixlore.dev>
In-Reply-To: <385329.rc1996685136@nixpkgs.nixlore.dev>
References: <385329@nixpkgs.nixlore.dev> <385329.rc1996685136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385329#discussion_r1997668550
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/orthanc.nix b/nixos/modules/services/misc/orthanc.nix
> @@ -0,0 +1,134 @@
> [...]
> +          This adds `services.orthanc.settings.HttpPort` to `networking.firewall.allowedTCPPorts`.
> +        '';
> +      };
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    services.orthanc.settings = options.services.orthanc.settings.default;

Yeah me too, and in the end I was like: "Oh it works perfectly fine! TIL !"
