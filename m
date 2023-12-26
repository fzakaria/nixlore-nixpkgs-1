From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] passage: add additional deps to wrapper
Date: Tue, 26 Dec 2023 11:47:56 +0000
Message-ID: <276704.rc1436418064@nixpkgs.nixlore.dev>
In-Reply-To: <276704.rc1436167876@nixpkgs.nixlore.dev>
References: <276704@nixpkgs.nixlore.dev> <276704.rc1436167876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276704#discussion_r1436418064
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/passage/default.nix b/pkgs/tools/security/passage/default.nix
> @@ -5,6 +5,12 @@
>  , substituteAll
>  , age
>  , getopt
> +, coreutils
> +, findutils
> +, gnugrep
> +, gnused
> +, qrencode

done
