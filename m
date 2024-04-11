From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adventure-games-studio: init at 3.6.1.23
Date: Thu, 11 Apr 2024 11:43:02 +0000
Message-ID: <303177.rc1560896718@nixpkgs.nixlore.dev>
In-Reply-To: <303177.patch.fe63779ae2b0@nixpkgs.nixlore.dev>
References: <303177@nixpkgs.nixlore.dev> <303177.patch.fe63779ae2b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303177#discussion_r1560896718
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ad/adventure-games-studio/package.nix b/pkgs/by-name/ad/adventure-games-studio/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +  meta = with lib; {
> +    homepage = "https://www.adventuregamestudio.co.uk/";
> +    description = "Adventure Game Studio engine (version 3) meant for running adventure games.";
> +    license = licenses.artistic2;
> +    maintainers = with maintainers; [ ByteSudoer ];
> +    platforms = platforms.unix;
> +    mainProgram = "ags";

```suggestion
    mainProgram = "ags3";
```

After thinking about it again, we probably want it to be `ags3`. There may be someone out there that wants both this and the existing `ags`.
