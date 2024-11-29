From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sv-lang: 3.0 -> 7.0
Date: Fri, 29 Nov 2024 07:49:00 +0000
Message-ID: <355401.rc1863089242@nixpkgs.nixlore.dev>
In-Reply-To: <355401.patch.3c71f72eed9b@nixpkgs.nixlore.dev>
References: <355401@nixpkgs.nixlore.dev> <355401.patch.3c71f72eed9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355401#discussion_r1863089242
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sv/sv-lang/package.nix b/pkgs/by-name/sv/sv-lang/package.nix
> @@ -5,38 +5,24 @@
> [...]
>      owner = "MikePopoloski";
>      repo = "slang";
>      rev = "v${version}";
> -    sha256 = "sha256-v2sStvukLFMRXGeATxvizmnwEPDE4kwnS06n+37OrJA=";
> +    sha256 = "sha256-msSc6jw2xbEZfOwtqwFEDIKcwf5SDKp+j15lVbNO98g=";
>    };
>  
> +  broken = stdenv.hostPlatform.isDarwin;

This should be meta.broken :)
