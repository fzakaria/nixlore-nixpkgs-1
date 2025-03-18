From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/72] postgresqlPackages: housekeeping
Date: Tue, 18 Mar 2025 17:18:13 +0000
Message-ID: <390487.rc2001565420@nixpkgs.nixlore.dev>
In-Reply-To: <390487.rc2000687533@nixpkgs.nixlore.dev>
References: <390487@nixpkgs.nixlore.dev> <390487.rc2000687533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390487#discussion_r2001565420
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/apache_datasketches.nix b/pkgs/servers/sql/postgresql/ext/apache_datasketches.nix
> @@ -15,20 +15,20 @@ let
> [...]
>      hash = "sha256-W41uAs3W4V7c9O/wBw3rut65bcmY8EdQS1/tPszMGqA=";
>    };
>  
>    cpp_src = fetchFromGitHub {
>      name = "datasketches-cpp";
>      owner = "apache";
>      repo = "datasketches-cpp";
> -    rev = "refs/tags/5.0.2";

I dropped the datasketches-cpp update as we can update that whenever datasketches-postgresql 1.8 is released.
