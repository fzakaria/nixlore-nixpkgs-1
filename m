From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Treewide cleanup meta description
Date: Fri, 07 Jun 2024 16:34:17 +0000
Message-ID: <317959.rc1631453416@nixpkgs.nixlore.dev>
In-Reply-To: <317959.r2104964559@nixpkgs.nixlore.dev>
References: <317959@nixpkgs.nixlore.dev> <317959.r2104964559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317959#discussion_r1631453416
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/noise-repellent/default.nix b/pkgs/applications/audio/noise-repellent/default.nix
> @@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
>    ];
>  
>    meta = with lib; {
> -    description = "An lv2 plugin for broadband noise reduction";
> +    description = "Lv2 plugin for broadband noise reduction";

```suggestion
    description = "LV2 plugin for broadband noise reduction";
```

fully capitalized in most other places
