From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] isolate: add module and module tests
Date: Mon, 22 Apr 2024 02:17:03 +0000
Message-ID: <305853.rc1574044225@nixpkgs.nixlore.dev>
In-Reply-To: <305853.patch.4ca92fb6eca4@nixpkgs.nixlore.dev>
References: <305853@nixpkgs.nixlore.dev> <305853.patch.4ca92fb6eca4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305853#discussion_r1574044225
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/isolate.nix b/nixos/modules/security/isolate.nix
> @@ -0,0 +1,134 @@
> [...]
> +      description = ''
> +        Extra configuration to append to the configuration file.
> +      '';
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +

Unnecessary empty line, please remove.
