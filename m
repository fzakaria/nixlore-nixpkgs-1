From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Treewide: remove inactive maintainer viric
Date: Sun, 28 Jul 2024 14:22:27 +0000
Message-ID: <330232.rc1694257412@nixpkgs.nixlore.dev>
In-Reply-To: <330232@nixpkgs.nixlore.dev>
References: <330232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330232#discussion_r1694257412
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/bsdgames/default.nix b/pkgs/games/bsdgames/default.nix
> @@ -63,7 +63,7 @@ stdenv.mkDerivation rec {
>      homepage = "http://www.t2-project.org/packages/bsd-games.html";
>      description = "Ports of all the games from NetBSD-current that are free";
>      license = lib.licenses.free;
> -    maintainers = with lib.maintainers; [viric];
> +    maintainers = with lib.maintainers; [ ];

```suggestion
    maintainers = [ ];
```
