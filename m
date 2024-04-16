From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aegisub: 3.3.3 -> feature_11
Date: Tue, 16 Apr 2024 23:13:06 +0000
Message-ID: <304476.rc1568028823@nixpkgs.nixlore.dev>
In-Reply-To: <304476.patch.87861b98b3ae@nixpkgs.nixlore.dev>
References: <304476@nixpkgs.nixlore.dev> <304476.patch.87861b98b3ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304476#discussion_r1568028823
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ae/aegisub/package.nix b/pkgs/by-name/ae/aegisub/package.nix
> @@ -53,34 +60,74 @@ let
> [...]
> +    rev = "R59";
> +    hash = "sha256-6w7GSC5ZNIhLpulni4sKq0OvuxHlTJRilBFGH5PQW8U=";
> +  };
> +
> +  AviSynthPlus = fetchFromGitHub {
> +    owner = "AviSynth";
> +    repo = "AviSynthPlus";
> +    # https://github.com/arch1t3cht/Aegisub/blob/feature_11/subprojects/avisynth.wrap#L3

```suggestion
```
