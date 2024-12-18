From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] root: 6.32.08 -> 6.34.00
Date: Wed, 18 Dec 2024 22:31:43 +0000
Message-ID: <342062.rc1890913277@nixpkgs.nixlore.dev>
In-Reply-To: <342062.rc1890910797@nixpkgs.nixlore.dev>
References: <342062@nixpkgs.nixlore.dev> <342062.rc1890910797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342062#discussion_r1890913277
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/root/package.nix b/pkgs/by-name/ro/root/package.nix
> @@ -81,37 +81,37 @@ stdenv.mkDerivation rec {
>      pkg-config
>      git
>    ];
> -  propagatedBuildInputs = [ nlohmann_json ];

https://github.com/NixOS/nixpkgs/pull/366357
