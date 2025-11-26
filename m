From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unicode-paracode: 2.9 -> 3.2.1, make it work with Python 3.13, add test
Date: Wed, 26 Nov 2025 16:46:38 +0000
Message-ID: <420887.rc2565726051@nixpkgs.nixlore.dev>
In-Reply-To: <420887.patch.71798e6078cf@nixpkgs.nixlore.dev>
References: <420887@nixpkgs.nixlore.dev> <420887.patch.71798e6078cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420887#discussion_r2565726051
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unicode-paracode/package.nix b/pkgs/by-name/un/unicode-paracode/package.nix
> @@ -8,15 +8,17 @@
> [...]
>    src = fetchFromGitHub {
>      owner = "garabik";
>      repo = "unicode";
> -    rev = "v${version}";
> -    sha256 = "sha256-FHAlZ5HID/FE9+YR7Dmc3Uh7E16QKORoD8g9jgTeQdY=";
> +    # TODO: Change back to "v${version}" after https://github.com/garabik/unicode/issues/27 is fixed.
> +    rev = "fa4fa6118d68c693ee14b97df6bf12d2fdbb37df";
> +    sha256 = "sha256-wgPJKzblwntRRD2062TPEth28KDycVqWheMTz0v5BVE=";

```suggestion
    hash = "sha256-wgPJKzblwntRRD2062TPEth28KDycVqWheMTz0v5BVE=";
```
