From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ricochet-refresh: 3.0.23 -> 3.0.24
Date: Fri, 07 Jun 2024 07:09:54 +0000
Message-ID: <317887.rc1630749179@nixpkgs.nixlore.dev>
In-Reply-To: <317887.patch.af05a4e39526@nixpkgs.nixlore.dev>
References: <317887@nixpkgs.nixlore.dev> <317887.patch.af05a4e39526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317887#discussion_r1630749179
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/ricochet-refresh/package.nix b/pkgs/by-name/ri/ricochet-refresh/package.nix
> @@ -3,24 +3,24 @@
>  , fetchFromGitHub
>  , qt5
>  , openssl
> -, protobuf3_20  # https://github.com/blueprint-freespeech/ricochet-refresh/issues/178
> +, protobuf_21  # https://github.com/blueprint-freespeech/ricochet-refresh/issues/178

it is recommend to change such overrides in all-packages.nix

https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#changing-implicit-attribute-defaults
