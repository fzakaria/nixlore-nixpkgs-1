From: "StefanoDeVuono" <StefanoDeVuono@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xeus: 3.2.0 -> 5.2.0
Date: Fri, 21 Mar 2025 22:56:21 +0000
Message-ID: <385730.rc2008445566@nixpkgs.nixlore.dev>
In-Reply-To: <385730.rc2007417682@nixpkgs.nixlore.dev>
References: <385730@nixpkgs.nixlore.dev> <385730.rc2007417682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385730#discussion_r2008445566
X-GitHub-Login: StefanoDeVuono
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xe/xeus-zmq/package.nix b/pkgs/by-name/xe/xeus-zmq/package.nix
> @@ -29,7 +44,7 @@ clangStdenv.mkDerivation rec {
>      cppzmq
>      libuuid
>      openssl
> -    xeus
> +    xeus_3_2_0

OK. Going back to just `xeus`
