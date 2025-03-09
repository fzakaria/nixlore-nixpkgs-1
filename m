From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libqmi: unbreak cross compilation
Date: Sun, 09 Mar 2025 09:16:29 +0000
Message-ID: <388297.rc1986261412@nixpkgs.nixlore.dev>
In-Reply-To: <388297.rc1986250427@nixpkgs.nixlore.dev>
References: <388297@nixpkgs.nixlore.dev> <388297.rc1986250427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388297#discussion_r1986261412
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libqmi/package.nix b/pkgs/by-name/li/libqmi/package.nix
> @@ -88,6 +88,7 @@ stdenv.mkDerivation rec {
>    ];
>  
>    doCheck = true;
> +  patches = [ ./build_doc_deps_by_default.patch ];

Done
