From: "jonathanlking" <jonathanlking@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p11-kit: Fix builds on non-NixOS systems (single-user install)
Date: Mon, 01 Jan 2024 17:41:28 +0000
Message-ID: <278099.rc1439063956@nixpkgs.nixlore.dev>
In-Reply-To: <278099.rc1439063600@nixpkgs.nixlore.dev>
References: <278099@nixpkgs.nixlore.dev> <278099.rc1439063600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278099#discussion_r1439063956
X-GitHub-Login: jonathanlking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/p11-kit/default.nix b/pkgs/development/libraries/p11-kit/default.nix
> @@ -63,6 +63,13 @@ stdenv.mkDerivation rec {
>      ]))
>    ];
>  
> +  preCheck = ''

No problem, thanks for the suggestions! 🙂
