From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/firefox: update document link
Date: Fri, 03 Nov 2023 08:59:57 +0000
Message-ID: <262278.rc1381323329@nixpkgs.nixlore.dev>
In-Reply-To: <262278.patch.92c106c09754@nixpkgs.nixlore.dev>
References: <262278@nixpkgs.nixlore.dev> <262278.patch.92c106c09754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262278#discussion_r1381323329
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/firefox.nix b/nixos/modules/programs/firefox.nix
> @@ -233,20 +233,22 @@ in
>          ] ++ optionals nmh.passff [
>            passff-host
>          ];
> -        cfg = let
> -          # copy-pasted from the wrapper; TODO: figure out fix
> -          applicationName = cfg.package.binaryName or (lib.getName cfg.package);
> +        cfg =

@linsui can you please revert formatting changes
