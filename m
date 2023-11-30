From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spectrwm: unstable-2023-05-07 -> 3.5.1
Date: Thu, 30 Nov 2023 03:15:04 +0000
Message-ID: <270187.rc1410107534@nixpkgs.nixlore.dev>
In-Reply-To: <270187.patch.4585058fc614@nixpkgs.nixlore.dev>
References: <270187@nixpkgs.nixlore.dev> <270187.patch.4585058fc614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270187#discussion_r1410107534
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/spectrwm/default.nix b/pkgs/applications/window-managers/spectrwm/default.nix
> @@ -2,13 +2,13 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "conformal";
>      repo = "spectrwm";
> -    rev = "06e3733175969c307a6fd47240a7a37b29d60513";
> -    sha256 = "QcEwFg9QTi+cCl2JghKOzEZ19LP/ZFMbZJAMJ0BLH9M=";
> +    rev = "SPECTRWM_3_5_1";
> +    sha256 = "Nlzo35OsNqFbR6nl3nnGXDWmwc8JlP4tyDuIGtKTnIY=";

```suggestion
    hash = "sha256-Nlzo35OsNqFbR6nl3nnGXDWmwc8JlP4tyDuIGtKTnIY=";
```
