From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] systemd: make systemd-ssh-generator work
Date: Fri, 14 Mar 2025 15:48:14 +0000
Message-ID: <372979.rc1995812211@nixpkgs.nixlore.dev>
In-Reply-To: <372979.patch.5e43294735d2@nixpkgs.nixlore.dev>
References: <372979@nixpkgs.nixlore.dev> <372979.patch.5e43294735d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372979#discussion_r1995812211
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/ssh.nix b/nixos/modules/programs/ssh.nix
> @@ -49,6 +49,15 @@ in
>          description = "Whether to configure SSH_ASKPASS in the environment.";
>        };
>  
> +      systemd-ssh-proxy.enable = lib.mkOption {
> +        type = lib.types.bool;
> +        default = true;
> +        description = ''
> +          Weither to enable systemd's ssh proxy plugin.

```suggestion
          Whether to enable systemd's ssh proxy plugin.
```
