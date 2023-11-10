From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/postgresql: deprecate ensurePermissions, fix ensureUsers for postgresql15
Date: Fri, 10 Nov 2023 17:47:02 +0000
Message-ID: <266270.rc1389702498@nixpkgs.nixlore.dev>
In-Reply-To: <266270.patch.d57926c0b62f@nixpkgs.nixlore.dev>
References: <266270@nixpkgs.nixlore.dev> <266270.patch.d57926c0b62f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266270#discussion_r1389702498
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -165,25 +165,13 @@ in
>                '';
>              };
>  
> -            ensurePermissions = mkOption {

Could we deprecate this, with instructions what to do, instead of outright deleting the option?
