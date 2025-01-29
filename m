From: "omares" <omares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/recyclarr: init module
Date: Wed, 29 Jan 2025 23:22:57 +0000
Message-ID: <374070.rc1934791353@nixpkgs.nixlore.dev>
In-Reply-To: <374070.rc1923009615@nixpkgs.nixlore.dev>
References: <374070@nixpkgs.nixlore.dev> <374070.rc1923009615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374070#discussion_r1934791353
X-GitHub-Login: omares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/recyclarr.nix b/nixos/modules/services/misc/recyclarr.nix
> @@ -0,0 +1,141 @@
> [...]
> +
> +    command = mkOption {
> +      type = types.str;
> +      default = "sync";
> +      description = "The recyclarr command to run (e.g., sync).";
> +    };
> +
> +    configFile = mkOption {

I applied the change and verified that the service is still working. I had to loosen some security permissions, but nothing major.
