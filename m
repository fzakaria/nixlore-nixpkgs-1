From: "NamesCode" <NamesCode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] catppuccin-whiskers: init at 2.4.0
Date: Sun, 16 Jun 2024 18:32:42 +0000
Message-ID: <317021.rc1641942950@nixpkgs.nixlore.dev>
In-Reply-To: <317021.rc1641941158@nixpkgs.nixlore.dev>
References: <317021@nixpkgs.nixlore.dev> <317021.rc1641941158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317021#discussion_r1641942950
X-GitHub-Login: NamesCode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/catppuccin-whiskers/package.nix b/pkgs/by-name/ca/catppuccin-whiskers/package.nix
> @@ -0,0 +1,24 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "catppuccin";
> +    repo = "whiskers";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-gxM2SZEc6RfV5XzSqCMxKqt7dPnsIIybl4B5bD66j6E=";
> +  };
> +
> +  buildAndTestSubdir = "whiskers";

Ah my bad. Noticed this earlier but forgot to remove
