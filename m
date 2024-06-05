From: "benneti" <benneti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libeduvpn-common: 1.2.1 -> 2.0.1 and eduvpn-client: 4.2.1 -> 4.3.0
Date: Wed, 05 Jun 2024 13:59:06 +0000
Message-ID: <317385.rc1627848031@nixpkgs.nixlore.dev>
In-Reply-To: <317385.rc1627336089@nixpkgs.nixlore.dev>
References: <317385@nixpkgs.nixlore.dev> <317385.rc1627336089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317385#discussion_r1627848031
X-GitHub-Login: benneti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/eduvpn-client/package.nix b/pkgs/by-name/ed/eduvpn-client/package.nix
> @@ -38,7 +40,12 @@ python3Packages.buildPythonApplication rec {
>      setuptools
>    ];
>  
> -  patches = [ ./nix-python-prefix.patch ];

fair, do you think it is worth it to readd it for now or can we leave it as is, and simply hope that nothing bad happens until the new versions comes out  (also accounting for that probably only very few people install the same package using nix and pip)?
