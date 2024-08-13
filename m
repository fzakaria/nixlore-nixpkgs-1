From: "herberteuler" <herberteuler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixosTests.taskchampion-sync-server: init
Date: Tue, 13 Aug 2024 03:22:54 +0000
Message-ID: <318892.rc1714618853@nixpkgs.nixlore.dev>
In-Reply-To: <318892.patch.54698e8db657@nixpkgs.nixlore.dev>
References: <318892@nixpkgs.nixlore.dev> <318892.patch.54698e8db657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318892#discussion_r1714618853
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/taskserver.nix b/nixos/tests/taskserver.nix
> @@ -81,7 +81,7 @@ in {
>      };
>  
>      client1 = { pkgs, ... }: {
> -      environment.systemPackages = [ pkgs.taskwarrior pkgs.gnutls ];
> +      environment.systemPackages = [ pkgs.taskwarrior2 pkgs.gnutls ];

Perhaps this `taskserver.nix` should be renamed to `taskserver2.nix` to highlight its purpose of testing version 2 of TaskWarrior?
