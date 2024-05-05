From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ssh: add services.openssh.package
Date: Sun, 05 May 2024 07:29:06 +0000
Message-ID: <309036.rc1590234486@nixpkgs.nixlore.dev>
In-Reply-To: <309036.rc1590157952@nixpkgs.nixlore.dev>
References: <309036@nixpkgs.nixlore.dev> <309036.rc1590157952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309036#discussion_r1590234486
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -169,6 +169,13 @@ in
> [...]
>        };
>  
> +      package = mkOption {
> +        type = types.package;
> +        default = config.programs.ssh.package;
> +        defaultText = literalExpression "programs.ssh.package";
> +        description = "OpenSSH package to use for sshd.";
> +      };

Fair enough !
