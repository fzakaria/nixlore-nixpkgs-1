From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/51] libuv: expose 'toDisable' from nix
Date: Fri, 10 Nov 2023 20:25:33 +0000
Message-ID: <266241.rc1389878628@nixpkgs.nixlore.dev>
In-Reply-To: <266241.rc1389752221@nixpkgs.nixlore.dev>
References: <266241@nixpkgs.nixlore.dev> <266241.rc1389752221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266241#discussion_r1389878628
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libuv/default.nix b/pkgs/development/libraries/libuv/default.nix
> @@ -26,6 +26,8 @@ stdenv.mkDerivation (finalAttrs: {
>    version = "1.46.0";
>    pname = "libuv";
>  
> +  __structuredAttrs = true;

thanks for the precision but how is a simple contributor like myself supposed to check that ? is there some kind of tooling or anyone to ping who can confirm it works on all platforms ?
