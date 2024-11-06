From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] alice-lg: Adopting package and refactoring
Date: Wed, 06 Nov 2024 17:40:31 +0000
Message-ID: <350031.rc1831465762@nixpkgs.nixlore.dev>
In-Reply-To: <350031.patch.d8ca7f6f4aa9@nixpkgs.nixlore.dev>
References: <350031@nixpkgs.nixlore.dev> <350031.patch.d8ca7f6f4aa9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350031#discussion_r1831465762
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/alice-lg/default.nix b/pkgs/servers/alice-lg/default.nix
> @@ -81,7 +86,7 @@ buildGoModule rec {
>      description = "Looking-glass for BGP sessions";
>      changelog = "https://github.com/alice-lg/alice-lg/blob/main/CHANGELOG.md";
>      license = licenses.bsd3;
> -    maintainers = [ ];
> +    maintainers = with maintainers; [ stv0g ];

That's in the wrong commit but I didn't see that 😅
