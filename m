From: "gabyx" <gabyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-town: 11.1.0 -> 13.0.0
Date: Thu, 28 Mar 2024 13:51:33 +0000
Message-ID: <299342.rc1543019574@nixpkgs.nixlore.dev>
In-Reply-To: <299342.rc1542127952@nixpkgs.nixlore.dev>
References: <299342@nixpkgs.nixlore.dev> <299342.rc1542127952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299342#discussion_r1543019574
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-town/default.nix b/pkgs/applications/version-management/git-town/default.nix
> @@ -63,7 +64,7 @@ buildGoModule rec {
>      description = "Generic, high-level git support for git-flow workflows";
>      homepage = "https://www.git-town.com/";
>      license = licenses.mit;
> -    maintainers = with maintainers; [ allonsy blaggacao ];
> +    maintainers = with maintainers; [ allonsy blaggacao gabyx];

Isn't there a format rule or  target to do this? aljeandra or so??
Wouldn't the repo benefit from some common format/linting such that everyone uses the same?
