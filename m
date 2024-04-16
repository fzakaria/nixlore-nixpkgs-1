From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aegisub: 3.3.3 -> feature_11
Date: Tue, 16 Apr 2024 23:13:40 +0000
Message-ID: <304476.rc1568029123@nixpkgs.nixlore.dev>
In-Reply-To: <304476.patch.87861b98b3ae@nixpkgs.nixlore.dev>
References: <304476@nixpkgs.nixlore.dev> <304476.patch.87861b98b3ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304476#discussion_r1568029123
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ae/aegisub/package.nix b/pkgs/by-name/ae/aegisub/package.nix
> @@ -53,34 +60,74 @@ let
> [...]
> +    # https://github.com/arch1t3cht/Aegisub/blob/feature_11/subprojects/avisynth.wrap#L3
> +    rev = "v3.7.2";
> +    hash = "sha256-PNIrDRJNKWEBPEKlCq0nE6UW0prVswE6mW+Fi4ROTAc=";
> +    fetchSubmodules = true;
> +  };
> +
> +  gtest = fetchurl {
> +    # https://github.com/arch1t3cht/Aegisub/blob/feature_11/subprojects/gtest.wrap#L4

```suggestion
```
