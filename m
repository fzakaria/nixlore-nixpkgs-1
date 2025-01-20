From: "SamLukeYes" <SamLukeYes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] xonsh.xontribs.xontrib-*: init at various
Date: Mon, 20 Jan 2025 17:37:05 +0000
Message-ID: <354733.rc1922712990@nixpkgs.nixlore.dev>
In-Reply-To: <354733.patch.f05513f3af28@nixpkgs.nixlore.dev>
References: <354733@nixpkgs.nixlore.dev> <354733.patch.f05513f3af28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354733#discussion_r1922712990
X-GitHub-Login: SamLukeYes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/xonsh.nix b/nixos/modules/programs/xonsh.nix
> @@ -32,6 +32,21 @@ in
>          type = lib.types.lines;
>        };
>  
> +      extraPackages = lib.mkOption {
> +        default = (ps: [ ]);
> +        type = with lib.types; coercedTo (listOf lib.types.package) (v: (_: v)) (functionTo (listOf lib.types.package));

![图片](https://github.com/user-attachments/assets/0f9c1dac-a64a-4cf0-9b8e-adcd1b9dd0b3)

It can merge. Amazing 👍
