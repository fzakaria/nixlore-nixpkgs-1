From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pg_tle: init at 1.4.0
Date: Fri, 07 Mar 2025 12:09:11 +0000
Message-ID: <387868.rc1984953610@nixpkgs.nixlore.dev>
In-Reply-To: <387868.patch.e7982b8195d0@nixpkgs.nixlore.dev>
References: <387868@nixpkgs.nixlore.dev> <387868.patch.e7982b8195d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387868#discussion_r1984953610
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/default.nix b/pkgs/servers/sql/postgresql/ext/default.nix
> @@ -68,8 +68,6 @@ in {
>  
>      pg_cron = super.callPackage ./pg_cron.nix { };
>  
> -    pg_tle = super.callPackage ./pg_tle.nix { };
> -

You removed the wrong part here. This part is needed - the alias you wanted to remove is in a different file ;)
