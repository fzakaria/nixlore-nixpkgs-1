From: "jwijenbergh" <jwijenbergh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libeduvpn-common: 1.2.1 -> 2.0.1 and eduvpn-client: 4.2.1 -> 4.3.0
Date: Wed, 05 Jun 2024 15:00:22 +0000
Message-ID: <317385.rc1627954211@nixpkgs.nixlore.dev>
In-Reply-To: <317385.rc1627336089@nixpkgs.nixlore.dev>
References: <317385@nixpkgs.nixlore.dev> <317385.rc1627336089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317385#discussion_r1627954211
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

as the intention is to remove it in the future, I would go for adding it. But my opinions on this are not super strong so if you feel like this is also good then we will go for this. Let me build the package and then approve
