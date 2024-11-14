From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] postgresqlPackages.pg_net: 0.8.0 -> 0.11.0
Date: Thu, 14 Nov 2024 04:06:40 +0000
Message-ID: <353532.rc1841531971@nixpkgs.nixlore.dev>
In-Reply-To: <353532.rc1828209050@nixpkgs.nixlore.dev>
References: <353532@nixpkgs.nixlore.dev> <353532.rc1828209050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353532#discussion_r1841531971
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pg_net.nix b/pkgs/servers/sql/postgresql/ext/pg_net.nix
> @@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
>      description = "Async networking for Postgres";
>      homepage    = "https://github.com/supabase/pg_net";
>      changelog   = "https://github.com/supabase/pg_net/releases/tag/v${version}";
> -    maintainers = with maintainers; [ thoughtpolice ];
> +    maintainers = with maintainers; [ thoughtpolice samrose ];

This is still in this commit and then you were just removed in a later commit.
