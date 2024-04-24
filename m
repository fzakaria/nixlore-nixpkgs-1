From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] private-gpt: init at 0.5.0
Date: Wed, 24 Apr 2024 19:00:54 +0000
Message-ID: <305586.rc1578376573@nixpkgs.nixlore.dev>
In-Reply-To: <305586.rc1578252086@nixpkgs.nixlore.dev>
References: <305586@nixpkgs.nixlore.dev> <305586.rc1578252086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305586#discussion_r1578376573
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/private-gpt.nix b/nixos/modules/services/misc/private-gpt.nix
> @@ -0,0 +1,109 @@
> [...]
> +        ExecStart = lib.getExe cfg.package;
> +        WorkingDirectory = cfg.stateDir;
> +        StateDirectory = "private-gpt";
> +        RuntimeDirectory = "private-gpt";
> +        RuntimeDirectoryMode = "0755";
> +        PrivateTmp = true;
> +        DynamicUser = true;
> +      };

Updated
