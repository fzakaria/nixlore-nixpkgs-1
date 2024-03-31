From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-town: 11.1.0 -> 13.0.0
Date: Sun, 31 Mar 2024 18:27:07 +0000
Message-ID: <299342.rc1545766744@nixpkgs.nixlore.dev>
In-Reply-To: <299342.rc1542127952@nixpkgs.nixlore.dev>
References: <299342@nixpkgs.nixlore.dev> <299342.rc1542127952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299342#discussion_r1545766744
X-GitHub-Login: SuperSandro2000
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

Formatting should be foremost locally consistent. If a list starts with a space, it should also end with one.

alejandra mostly produces weird code and isn't really recommendable. 

There is a formatting RFC that is being worked on.
