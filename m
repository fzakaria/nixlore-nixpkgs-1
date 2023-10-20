From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/incus: init module and tests
Date: Fri, 20 Oct 2023 18:37:41 +0000
Message-ID: <262347.rc1367378837@nixpkgs.nixlore.dev>
In-Reply-To: <262347.rc1367358674@nixpkgs.nixlore.dev>
References: <262347@nixpkgs.nixlore.dev> <262347.rc1367358674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262347#discussion_r1367378837
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/incus.nix b/nixos/modules/virtualisation/incus.nix
> @@ -0,0 +1,251 @@
> [...]
> +      };
> +
> +      socketActivation = lib.mkEnableOption (
> +        lib.mdDoc ''
> +          Use socket-activation to start incus.service. Enabling this option
> +          will stop the service from starting automatically on boot.
> +        ''
> +      );

Thanks, I was unaware of this prepend.
