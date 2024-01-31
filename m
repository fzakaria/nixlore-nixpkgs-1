From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cronutils: init at 1.10
Date: Wed, 31 Jan 2024 21:25:57 +0000
Message-ID: <279001.rc1473483850@nixpkgs.nixlore.dev>
In-Reply-To: <279001.rc1472866225@nixpkgs.nixlore.dev>
References: <279001@nixpkgs.nixlore.dev> <279001.rc1472866225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279001#discussion_r1473483850
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cronutils/package.nix b/pkgs/by-name/cr/cronutils/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "google";
> +    repo = "cronutils";
> +    rev = "version/${version}";
> +    hash = "sha256-XJksfX4jqE32l4HipvO26iv9W4c0Iss6DenlEatdL1k=";
> +  };
> +
> +  makeFlags = [ "DESTDIR=$(out)" "prefix=" ];

I've removed `DESTDIR` and set `prefix=$(out)`, I hope I got that right from the thread.
