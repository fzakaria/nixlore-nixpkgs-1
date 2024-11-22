From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pgbouncer: rework RFC42 integration
Date: Fri, 22 Nov 2024 16:00:16 +0000
Message-ID: <356965.rc1854181374@nixpkgs.nixlore.dev>
In-Reply-To: <356965.rc1848004762@nixpkgs.nixlore.dev>
References: <356965@nixpkgs.nixlore.dev> <356965.rc1848004762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356965#discussion_r1854181374
X-GitHub-Login: Ma27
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

I copied those from the module before bfb9d18 and just changed the option names accordingly, so I don't expect any surprises.
