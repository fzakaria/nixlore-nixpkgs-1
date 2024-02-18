From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlPackages.pgvecto-rs: init at 0.2.1
Date: Sun, 18 Feb 2024 08:46:33 +0000
Message-ID: <281192.rc1493688193@nixpkgs.nixlore.dev>
In-Reply-To: <281192.patch.306032197810@nixpkgs.nixlore.dev>
References: <281192@nixpkgs.nixlore.dev> <281192.patch.306032197810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281192#discussion_r1493688193
X-GitHub-Login: Atemu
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

@infinisil by-name CI fails here but I don't think it should since this isn't all-packages.nix.
