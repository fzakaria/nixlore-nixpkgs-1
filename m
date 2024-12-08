From: "makuru-org" <makuru-org@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-resolved: add `Dns` option to allow users to use `DoT`.
Date: Sun, 08 Dec 2024 15:13:14 +0000
Message-ID: <362613.rc1874921093@nixpkgs.nixlore.dev>
In-Reply-To: <362613.rc1874565517@nixpkgs.nixlore.dev>
References: <362613@nixpkgs.nixlore.dev> <362613.rc1874565517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362613#discussion_r1874921093
X-GitHub-Login: makuru-org
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/resolved.nix b/nixos/modules/system/boot/resolved.nix
> @@ -16,6 +16,7 @@ let
>      ${optionalString (cfg.domains != [])
>        "Domains=${concatStringsSep " " cfg.domains}"}
>      LLMNR=${cfg.llmnr}
> +    DNS=${cfg.dns}

Implemented the change, thanks for catching it.
