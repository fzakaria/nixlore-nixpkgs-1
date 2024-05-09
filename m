From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coost: 3.0.0 -> 3.0.2, migrate to by-name
Date: Thu, 09 May 2024 13:38:35 +0000
Message-ID: <310221.rc1595466173@nixpkgs.nixlore.dev>
In-Reply-To: <310221.patch.1b448e33fe12@nixpkgs.nixlore.dev>
References: <310221@nixpkgs.nixlore.dev> <310221.patch.1b448e33fe12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310221#discussion_r1595466173
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/coost/package.nix b/pkgs/by-name/co/coost/package.nix
> @@ -34,6 +34,7 @@ stdenv.mkDerivation rec {
>      "-DBUILD_SHARED_LIBS=ON"
>    ] ++ lib.optional withCurl "-DWITH_LIBCURL=ON" ++ lib.optional withOpenSSL "-DWITH_OPENSSL=ON";
>  
> +  output = [ "out" "dev" ];

outputs?
