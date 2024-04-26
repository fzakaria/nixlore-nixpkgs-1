From: "hexchen" <hexchen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tayga: add mappings option
Date: Fri, 26 Apr 2024 20:17:48 +0000
Message-ID: <307051.rc1581492587@nixpkgs.nixlore.dev>
In-Reply-To: <307051.patch.e83b8cfd4337@nixpkgs.nixlore.dev>
References: <307051@nixpkgs.nixlore.dev> <307051.patch.e83b8cfd4337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307051#discussion_r1581492587
X-GitHub-Login: hexchen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tayga.nix b/nixos/modules/services/networking/tayga.nix
> @@ -103,13 +105,20 @@ in
>        dataDir = mkOption {
>          type = types.path;
>          default = "/var/lib/tayga";
> -        description = "Directory for persistent data";
> +        description = "Directory for persistent data.";

I'm unsure about the trailing dots, any specific reason you added them?
