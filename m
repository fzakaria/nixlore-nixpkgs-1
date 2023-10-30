From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresql_11: remove
Date: Mon, 30 Oct 2023 13:58:55 +0000
Message-ID: <264250.rc1376269285@nixpkgs.nixlore.dev>
In-Reply-To: <264250.patch.945cdad4ee2f@nixpkgs.nixlore.dev>
References: <264250@nixpkgs.nixlore.dev> <264250.patch.945cdad4ee2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264250#discussion_r1376269285
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pipelinedb.nix b/pkgs/servers/sql/postgresql/ext/pipelinedb.nix
> @@ -34,6 +34,5 @@ stdenv.mkDerivation rec {
>      license = licenses.asl20;
>      platforms = postgresql.meta.platforms;
>      maintainers = [ maintainers.marsam ];
> -    broken = versions.major postgresql.version != "11";

I think it could better to remove this file, since PipelineDB only supports PostgreSQL 11, and has been abandoned by upstream.
