From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] steam: decimate
Date: Thu, 12 Sep 2024 08:33:32 +0000
Message-ID: <341219.rc1756398471@nixpkgs.nixlore.dev>
In-Reply-To: <341219.patch.a3ccb7f562a9@nixpkgs.nixlore.dev>
References: <341219@nixpkgs.nixlore.dev> <341219.patch.a3ccb7f562a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341219#discussion_r1756398471
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/steam/fhsenv.nix b/pkgs/games/steam/fhsenv.nix
> @@ -237,7 +240,6 @@ in buildFHSEnv rec {
>      rtmpdump
>    ]
>    # This needs to come from pkgs as the passed-in steam-runtime-wrapped may not be the same architecture

```suggestion
```
