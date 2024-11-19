From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pgbouncer: rework RFC42 integration
Date: Tue, 19 Nov 2024 09:45:34 +0000
Message-ID: <356965.rc1848004762@nixpkgs.nixlore.dev>
In-Reply-To: <356965.patch.2995b3825e14@nixpkgs.nixlore.dev>
References: <356965@nixpkgs.nixlore.dev> <356965.patch.2995b3825e14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356965#discussion_r1848004762
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/pgbouncer.nix b/nixos/modules/services/databases/pgbouncer.nix
> @@ -128,7 +135,181 @@ in
>      };
>  
>      settings = lib.mkOption {
> -      type = settingsFormat.type;
> +      type = lib.types.submodule {

I didn't have the concentration to proofread all the options but generally looked okay to me.
