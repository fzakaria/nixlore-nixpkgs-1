From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesonlsp: init at 4.2.2
Date: Sat, 30 Mar 2024 10:31:41 +0000
Message-ID: <269042.rc1545269343@nixpkgs.nixlore.dev>
In-Reply-To: <269042.rc1544886362@nixpkgs.nixlore.dev>
References: <269042@nixpkgs.nixlore.dev> <269042.rc1544886362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269042#discussion_r1545269343
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mesonlsp/package.nix b/pkgs/by-name/me/mesonlsp/package.nix
> @@ -0,0 +1,144 @@
> [...]
> +    mercurial
> +    pkg-config
> +    subversion
> +  ];
> +
> +  mesonFlags = [
> +    "-Dbenchmarks=false"
> +    "-Dtests=false"

Well, because there was hardly any need for me to bother about it.
