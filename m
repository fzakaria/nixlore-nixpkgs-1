From: "tm-drtina" <tm-drtina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: add `upgrade.*` options
Date: Wed, 17 Jul 2024 17:20:32 +0000
Message-ID: <327966.rc1681421007@nixpkgs.nixlore.dev>
In-Reply-To: <327966.rc1681387906@nixpkgs.nixlore.dev>
References: <327966@nixpkgs.nixlore.dev> <327966.rc1681387906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327966#discussion_r1681421007
X-GitHub-Login: tm-drtina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -89,9 +115,18 @@ in
>          description = "Check the syntax of the configuration file at compile time";
>        };
>  
> +      databaseDir = mkOption {

Yeah, I should split it...
It's a prerequisite for this PR, but should be merged separately
