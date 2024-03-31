From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libtoxcore: 0.2.18 -> 0.2.19
Date: Sun, 31 Mar 2024 21:44:40 +0000
Message-ID: <299633.rc1545806733@nixpkgs.nixlore.dev>
In-Reply-To: <299633.rc1545595668@nixpkgs.nixlore.dev>
References: <299633@nixpkgs.nixlore.dev> <299633.rc1545595668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299633#discussion_r1545806733
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/toxic/package.nix b/pkgs/by-name/to/toxic/package.nix
> @@ -23,11 +23,12 @@ stdenv.mkDerivation rec {
> [...]
> +  meta = src.meta // {
>      description = "Reference CLI for Tox";
>      mainProgram = "toxic";
> -    license = licenses.gpl3Plus;
> -    maintainers = with maintainers; [ ehmry ];
> -    platforms = platforms.linux;
> +    homepage = "https://github.com/TokTok/toxic";
> +    license = lib.licenses.gpl3Plus;

Indeed, this should be `gpl3Only`.
