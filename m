From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] engelsystem: cleanup
Date: Mon, 18 Mar 2024 16:00:48 +0000
Message-ID: <296921.rc1528840072@nixpkgs.nixlore.dev>
In-Reply-To: <296921.patch.93aba53a0841@nixpkgs.nixlore.dev>
References: <296921@nixpkgs.nixlore.dev> <296921.patch.93aba53a0841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296921#discussion_r1528840072
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/engelsystem/default.nix b/pkgs/servers/web-apps/engelsystem/default.nix
> @@ -39,13 +41,13 @@ stdenv.mkDerivation rec {
> [...]
>      description =
>        "Coordinate your volunteers in teams, assign them to work shifts or let them decide for themselves when and where they want to help with what";
>      homepage = "https://engelsystem.de";
> -    changelog = "https://github.com/engelsystem/engelsystem/releases/tag/v${version}";
>      license = licenses.gpl2;
> -    maintainers = with maintainers; [ kloenk ];
>      mainProgram = "migrate";
> +    maintainers = with maintainers; [ kloenk ];

```suggestion
    maintainers = with maintainers; [ ];
```

I believe @Kloenk told me he does not maintain this anymore.
