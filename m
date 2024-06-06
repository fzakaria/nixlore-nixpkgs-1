From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polychromatic: 0.8.0 -> 0.9.1
Date: Thu, 06 Jun 2024 00:09:00 +0000
Message-ID: <306509.rc1628577265@nixpkgs.nixlore.dev>
In-Reply-To: <306509.patch.3ef476f22b01@nixpkgs.nixlore.dev>
References: <306509@nixpkgs.nixlore.dev> <306509.patch.3ef476f22b01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306509#discussion_r1628577265
X-GitHub-Login: SuperSandro2000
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

that's a good typo 😂
