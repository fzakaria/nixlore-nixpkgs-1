From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] postgresql: improve passthru.tests
Date: Fri, 01 Nov 2024 22:27:42 +0000
Message-ID: <352966.rc1826346276@nixpkgs.nixlore.dev>
In-Reply-To: <352966.patch.9035573855d9@nixpkgs.nixlore.dev>
References: <352966@nixpkgs.nixlore.dev> <352966.patch.9035573855d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352966#discussion_r1826346276
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/postgresql-tls-client-cert.nix b/nixos/tests/postgresql-tls-client-cert.nix
> @@ -133,9 +126,8 @@ let
>      };
>  
>  in
> -if package == null then

Isn't the `package` argument obsolete now?
