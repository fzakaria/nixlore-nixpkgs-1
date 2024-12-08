From: "Yethal" <Yethal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/virtualisation: additional configuration options
Date: Sun, 08 Dec 2024 17:13:53 +0000
Message-ID: <349537.rc1874971701@nixpkgs.nixlore.dev>
In-Reply-To: <349537.rc1874770190@nixpkgs.nixlore.dev>
References: <349537@nixpkgs.nixlore.dev> <349537.rc1874770190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349537#discussion_r1874971701
X-GitHub-Login: Yethal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/oci-containers.nix b/nixos/modules/virtualisation/oci-containers.nix
> @@ -247,192 +254,311 @@ let
> [...]
> +            Capabilities to drop from container
> +          '';
> +          example = literalExpression ''
> +            {
> +              SYS_ADMIN = true;
> +            {
> +          '';
> +        };

Various declarative wrappers over Docker/podman (Ansible, docker-compose etc) also use separate cap_add and cap_drop options
