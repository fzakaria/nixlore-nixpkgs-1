From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] manticoresearch: 6.2.12 -> 6.3.6
Date: Wed, 02 Oct 2024 10:21:29 +0000
Message-ID: <345904.rc1784266005@nixpkgs.nixlore.dev>
In-Reply-To: <345904.rc1784265463@nixpkgs.nixlore.dev>
References: <345904@nixpkgs.nixlore.dev> <345904.rc1784265463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345904#discussion_r1784266005
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/manticoresearch/package.nix b/pkgs/by-name/ma/manticoresearch/package.nix
> @@ -51,16 +51,57 @@ let
>        platforms = lib.platforms.all;
>      };
>    });
> +
> +  cctz = stdenv.mkDerivation {
> +    pname = "manticore-cctz";
> +    version = "unstable-2024-05-08";

i guess i doesn't matter if this isn't exposed attribute
