From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polychromatic: 0.8.0 -> 0.9.1
Date: Sat, 08 Jun 2024 19:45:24 +0000
Message-ID: <306509.rc1632097982@nixpkgs.nixlore.dev>
In-Reply-To: <306509.rc1628577265@nixpkgs.nixlore.dev>
References: <306509@nixpkgs.nixlore.dev> <306509.rc1628577265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306509#discussion_r1632097982
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/polychromatic/default.nix b/pkgs/applications/misc/polychromatic/default.nix
> @@ -49,23 +51,31 @@ python3Packages.buildPythonApplication rec {
> [...]
> +      usbutils
> +    ]
> +    ++ [
> +      libayatana-appindicator
> +      psmisc
> +    ];
>  
>    dontWrapGapps = true;

Thanks for fixing it
