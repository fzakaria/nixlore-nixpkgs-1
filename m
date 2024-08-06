From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Extended frigate
Date: Tue, 06 Aug 2024 11:43:05 +0000
Message-ID: <332689.rc1705391110@nixpkgs.nixlore.dev>
In-Reply-To: <332689.patch.857bbd5a1da2@nixpkgs.nixlore.dev>
References: <332689@nixpkgs.nixlore.dev> <332689.patch.857bbd5a1da2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332689#discussion_r1705391110
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/frigate.nix b/nixos/modules/services/video/frigate.nix
> @@ -39,7 +38,7 @@ let
>                  '';
>                };
>                roles = mkOption {
> -                type = listOf (enum [ "detect" "record" "rtmp" ]);
> +                type = listOf (enum [ "detect" "record" "rtmp" "audio" ]);

```suggestion
                type = listOf (enum [ "audio" "detect" "record" "rtmp" ]);
```

Keep lists sorted alphabetically.
