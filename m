From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prosody: 0.12.4 -> 13.0.2
Date: Thu, 31 Jul 2025 12:28:39 +0000
Message-ID: <417221.rc2245245282@nixpkgs.nixlore.dev>
In-Reply-To: <417221.patch.724823fe237d@nixpkgs.nixlore.dev>
References: <417221@nixpkgs.nixlore.dev> <417221.patch.724823fe237d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417221#discussion_r2245245282
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/xmpp/prosody/default.nix b/pkgs/servers/xmpp/prosody/default.nix
> @@ -109,6 +113,10 @@ stdenv.mkDerivation rec {
> [...]
>      homepage = "https://prosody.im";
>      platforms = platforms.linux;
> -    maintainers = with maintainers; [ toastal ];
> +    mainProgram = "prosody";
> +    maintainers = with maintainers; [
> +      toastal
> +      mirror230469
> +    ];

```suggestion
    ];
    teams = [ lib.teams.c3d2 ];
```
