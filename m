From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] q5go: init at 2.1.3
Date: Mon, 01 Apr 2024 15:28:11 +0000
Message-ID: <300324.rc1546449471@nixpkgs.nixlore.dev>
In-Reply-To: <300324.patch.ebace4b0e076@nixpkgs.nixlore.dev>
References: <300324@nixpkgs.nixlore.dev> <300324.patch.ebace4b0e076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300324#discussion_r1546449471
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/q5/q5go/package.nix b/pkgs/by-name/q5/q5go/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    autoreconfHook
> +  ];
> +
> +  meta = {
> +    description = "A tool for Go players: SGF editor, analysis tool, game database and pattern search tool, IGS client";
> +    license = lib.licenses.gpl2Only;
> +    maintainers = with lib.maintainers; [ laalsaas ];
> +    homepage = "https://github.com/bernds/q5Go";

```suggestion
    homepage = "https://github.com/bernds/q5Go";
    mainProgram = "q5go";
    platforms = lib.platforms.all;
```
