From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcdreforged: init at 2.12.3
Date: Mon, 10 Jun 2024 00:10:17 +0000
Message-ID: <312413.rc1632438995@nixpkgs.nixlore.dev>
In-Reply-To: <312413.rc1632383252@nixpkgs.nixlore.dev>
References: <312413@nixpkgs.nixlore.dev> <312413.rc1632383252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312413#discussion_r1632438995
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcdreforged/package.nix b/pkgs/by-name/mc/mcdreforged/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "Fallen-Breath";
> +    repo = "MCDReforged";
> +    rev = "refs/tags/v${version}";
> +    sha256 = "sha256-MLub++mkkB/jshpHJXtqgIhs7Gcb4jHUyHqGE65S8A8=";
> +  };
> +
> +  disabled = python3.pkgs.pythonOlder "3.8";

It seems to be a common practice in other python packages. Any related documentation?
