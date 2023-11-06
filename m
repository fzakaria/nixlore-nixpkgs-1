From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kavita: 0.7.1.4 -> 0.7.11.2
Date: Mon, 06 Nov 2023 15:16:40 +0000
Message-ID: <263649.rc1383499113@nixpkgs.nixlore.dev>
In-Reply-To: <263649.patch.5ea6877df46a@nixpkgs.nixlore.dev>
References: <263649@nixpkgs.nixlore.dev> <263649.patch.5ea6877df46a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263649#discussion_r1383499113
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/kavita.nix b/nixos/modules/services/web-apps/kavita.nix
> @@ -27,16 +30,31 @@ in {
> [...]
>        '';
>      };
> -    port = lib.mkOption {
> -      default = 5000;
> -      type = lib.types.port;
> -      description = lib.mdDoc "Port to bind to.";
> -    };
> -    ipAdresses = lib.mkOption {

Damn that was a typo on my part, my bad :skull:
