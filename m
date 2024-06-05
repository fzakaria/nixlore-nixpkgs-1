From: "jwijenbergh" <jwijenbergh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libeduvpn-common: 1.2.1 -> 2.0.1 and eduvpn-client: 4.2.1 -> 4.3.0
Date: Wed, 05 Jun 2024 13:12:27 +0000
Message-ID: <317385.rc1627752807@nixpkgs.nixlore.dev>
In-Reply-To: <317385.rc1627336089@nixpkgs.nixlore.dev>
References: <317385@nixpkgs.nixlore.dev> <317385.rc1627336089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317385#discussion_r1627752807
X-GitHub-Login: jwijenbergh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/eduvpn-client/package.nix b/pkgs/by-name/ed/eduvpn-client/package.nix
> @@ -38,7 +40,12 @@ python3Packages.buildPythonApplication rec {
>      setuptools
>    ];
>  
> -  patches = [ ./nix-python-prefix.patch ];

I agree with you, but this ensures the nix package would never clash with any other installs of eduvpn. E.g. through pip. For e.g. 4.4.0 I will think about how I can solve this better
