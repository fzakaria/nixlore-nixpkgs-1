From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresql_11: remove
Date: Mon, 30 Oct 2023 14:04:21 +0000
Message-ID: <264250.rc1376277524@nixpkgs.nixlore.dev>
In-Reply-To: <264250.rc1376269285@nixpkgs.nixlore.dev>
References: <264250@nixpkgs.nixlore.dev> <264250.rc1376269285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264250#discussion_r1376277524
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pipelinedb.nix b/pkgs/servers/sql/postgresql/ext/pipelinedb.nix
> @@ -34,6 +34,5 @@ stdenv.mkDerivation rec {
>      license = licenses.asl20;
>      platforms = postgresql.meta.platforms;
>      maintainers = [ maintainers.marsam ];
> -    broken = versions.major postgresql.version != "11";

(not to self: `== != !=` :upside_down_face: )

Anyways, dropped it now!
