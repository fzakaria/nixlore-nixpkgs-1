From: "shivaraj-bh" <shivaraj-bh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] system_stats: init at 3.0
Date: Wed, 19 Jun 2024 15:49:32 +0000
Message-ID: <319256.rc1646440858@nixpkgs.nixlore.dev>
In-Reply-To: <319256.rc1646368702@nixpkgs.nixlore.dev>
References: <319256@nixpkgs.nixlore.dev> <319256.rc1646368702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319256#discussion_r1646440858
X-GitHub-Login: shivaraj-bh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/system_stats.nix b/pkgs/servers/sql/postgresql/ext/system_stats.nix
> @@ -0,0 +1,36 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "EnterpriseDB";
> +    repo = "system_stats";
> +    rev = "v${version}";
> +    hash = "sha256-LuX7/LOi0rl6L/kjbjq7rr2zPcGIOYB7hdZBNJ9xqak=";
> +  };
> +
> +  installPhase = ''

Done!
