From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.chime: init at 0.7-unstable-2023-03-06
Date: Mon, 23 Dec 2024 18:24:53 +0000
Message-ID: <367491.rc1896017897@nixpkgs.nixlore.dev>
In-Reply-To: <367491.patch.a60d20ee7591@nixpkgs.nixlore.dev>
References: <367491@nixpkgs.nixlore.dev> <367491.patch.a60d20ee7591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367491#discussion_r1896017897
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/chime/default.nix b/pkgs/development/python-modules/chime/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "MaxHalford";
> +    repo = "chime";
> +    rev = "083654b8886463acaff64f72224081a10260373b";
> +    hash = "sha256-t+ri/1JuczUFP7txRU8+5MaETMcsjLnuXbacJMzGf98=";
> +  };
> +
> +  passthru.updateScript = unstableGitUpdater { };

Only move this passthru right before meta then LGTM
