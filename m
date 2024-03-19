From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trexio: init at 2.4.2
Date: Tue, 19 Mar 2024 08:45:23 +0000
Message-ID: <296940.rc1529950928@nixpkgs.nixlore.dev>
In-Reply-To: <296940.rc1529164061@nixpkgs.nixlore.dev>
References: <296940@nixpkgs.nixlore.dev> <296940.rc1529164061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296940#discussion_r1529950928
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/trexio/package.nix b/pkgs/by-name/tr/trexio/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +,
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "trexio";
> +  version = "2.4.2";
> +
> +  # TRex IO contains some generated code, which is part of the source tarball

Hm yes but as far as I understood the documentation I requires Emacs? Also, the `.devel` file needs to be removed and I thought if it it isn't necessary to depend on python, then why do it? :)
