From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.sqlite_fdw: init at 2.4.0
Date: Thu, 14 Nov 2024 19:53:18 +0000
Message-ID: <350353.rc1842811957@nixpkgs.nixlore.dev>
In-Reply-To: <350353.rc1842772919@nixpkgs.nixlore.dev>
References: <350353@nixpkgs.nixlore.dev> <350353.rc1842772919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350353#discussion_r1842811957
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/sqlite_fdw.nix b/pkgs/servers/sql/postgresql/ext/sqlite_fdw.nix
> @@ -0,0 +1,35 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  sqlite,
> +  postgresql,

The `postgresql` argument is also used to mark version 17+ as broken. Is there another way to access the postgres version used?
