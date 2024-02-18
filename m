From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlPackages.pgvecto-rs: init at 0.2.1
Date: Sun, 18 Feb 2024 12:28:47 +0000
Message-ID: <281192.rc1493754915@nixpkgs.nixlore.dev>
In-Reply-To: <281192.rc1493688193@nixpkgs.nixlore.dev>
References: <281192@nixpkgs.nixlore.dev> <281192.rc1493688193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281192#discussion_r1493754915
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/packages.nix b/pkgs/servers/sql/postgresql/packages.nix
> @@ -44,6 +44,8 @@ self: super: {
>  
>      pgsql-http = super.callPackage ./ext/pgsql-http.nix { };
>  
> +    pgvecto-rs = super.callPackage ./ext/pgvecto-rs { };
> +

Seems to have been caused by commit https://github.com/NixOS/nixpkgs/commit/a8a7369c36120acb9ca43376504b6e9babed7261, which was reverted in the meantime, https://github.com/NixOS/nixpkgs/commit/ac637ef21ecc2f0a1a0987fe9ce1d7f0d7f42fca.
I've edited the PR description again to trigger the CI and it passes now.
