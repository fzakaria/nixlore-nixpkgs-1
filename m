From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] angular-language-server: init at 18.2.0
Date: Sat, 28 Sep 2024 22:49:04 +0000
Message-ID: <343326.rc1779812773@nixpkgs.nixlore.dev>
In-Reply-To: <343326.patch.c8f25c60d8f5@nixpkgs.nixlore.dev>
References: <343326@nixpkgs.nixlore.dev> <343326.patch.c8f25c60d8f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343326#discussion_r1779812773
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/angular-language-server/package.nix b/pkgs/by-name/an/angular-language-server/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "angular";
> +    repo = "vscode-ng-language-service";
> +    rev = "v${version}";
> +    hash = "sha256-9+WWKvy/Vu4k0BzJwPEme+9+eDPI1QP0+Ds1CbErCN8=";
> +  };
> +
> +  yarnLock = src + "/yarn.lock";

Is this necessary?
