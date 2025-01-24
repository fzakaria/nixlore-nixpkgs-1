From: "cbleslie" <cbleslie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monitorcontrol: 4.2.0 -> 4.3.3
Date: Fri, 24 Jan 2025 04:05:53 +0000
Message-ID: <375061.rc1928060382@nixpkgs.nixlore.dev>
In-Reply-To: <375061.patch.68c483273219@nixpkgs.nixlore.dev>
References: <375061@nixpkgs.nixlore.dev> <375061.patch.68c483273219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375061#discussion_r1928060382
X-GitHub-Login: cbleslie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/monitorcontrol/package.nix b/pkgs/by-name/mo/monitorcontrol/package.nix
> @@ -2,26 +2,31 @@
> [...]
>      url = "https://github.com/MonitorControl/${pname}/releases/download/v${version}/MonitorControl.${version}.dmg";
> -    sha256 = "Q96uK6wVe1D2uLvWL+pFR6LcmrU7cgmr2Y5tPvvTDgI=";
> +    hash = "sha256-myx3adoU3FYYrs6LFRSiXtwSsoaujjQ/PYgAF/Xuk2g=";
>    };
>  
> -  # MonitorControl.${version}.dmg is APFS formatted, unpack with 7zz
> -  nativeBuildInputs = [ _7zz ];
> +  nativeBuildInputs = [ undmg ];

Back to undmg it seems. 😂
