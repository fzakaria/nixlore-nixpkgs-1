From: "PassiveLemon" <PassiveLemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: init at 0.12
Date: Sun, 03 Mar 2024 18:30:30 +0000
Message-ID: <293058.rc1510346516@nixpkgs.nixlore.dev>
In-Reply-To: <293058.rc1510343098@nixpkgs.nixlore.dev>
References: <293058@nixpkgs.nixlore.dev> <293058.rc1510343098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293058#discussion_r1510346516
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wivrn.nix b/nixos/modules/programs/wivrn.nix
> @@ -0,0 +1,43 @@
> [...]
> +          Whether to open the default ports in the firewall for the WiVRn server.
> +        '';
> +      };
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    environment.systemPackages = [ cfg.package ];

Sideloaded the APK and connected to the server. It appears it is just like Monado so we need to implement those service options here too
