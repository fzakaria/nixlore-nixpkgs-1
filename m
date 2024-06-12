From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] freebsd: various improvements and new packages
Date: Wed, 12 Jun 2024 12:46:41 +0000
Message-ID: <315176.rc1636395287@nixpkgs.nixlore.dev>
In-Reply-To: <315176.rc1636322690@nixpkgs.nixlore.dev>
References: <315176@nixpkgs.nixlore.dev> <315176.rc1636322690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315176#discussion_r1636395287
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/libcxxrt.nix b/pkgs/os-specific/bsd/freebsd/pkgs/libcxxrt.nix
> @@ -8,4 +8,6 @@ mkDerivation {
>    pname = "libcxxrt";
>    path = "lib/libcxxrt";
>    extraPaths = [ "contrib/libcxxrt" ];
> +  noLibcxx = true;

(In general, I hope we can put at least `out` and `dev` outputs on most things. But that can be a future PR.)
