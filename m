From: "PassiveLemon" <PassiveLemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: init at 0.12
Date: Sun, 03 Mar 2024 20:39:21 +0000
Message-ID: <293058.rc1510390048@nixpkgs.nixlore.dev>
In-Reply-To: <293058.rc1510343098@nixpkgs.nixlore.dev>
References: <293058@nixpkgs.nixlore.dev> <293058.rc1510343098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293058#discussion_r1510390048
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

I've just now pushed a commit that has the Monado configuration options from your module.
