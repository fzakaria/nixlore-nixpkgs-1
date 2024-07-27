From: "nixf-tidy-review" <nixf-tidy-review@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Seafile: 10.0.1 -> 11.0.12
Date: Sat, 27 Jul 2024 21:03:55 +0000
Message-ID: <318727.rc1694017567@nixpkgs.nixlore.dev>
In-Reply-To: <318727.patch.e6e65f022cec@nixpkgs.nixlore.dev>
References: <318727@nixpkgs.nixlore.dev> <318727.patch.e6e65f022cec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318727#discussion_r1694017567
X-GitHub-Login: nixf-tidy-review
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/seafile-server/default.nix b/pkgs/servers/seafile-server/default.nix
> @@ -1,48 +1,60 @@
> [...]
> +      lib
> +      fetchFromGitHub
> +      cmake
> +      libevent
> +      ;
>    };
>  in
>  stdenv.mkDerivation rec {

attrset is not necessary to be `rec`ursive
