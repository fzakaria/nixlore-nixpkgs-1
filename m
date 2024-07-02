From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] marwaita: 20.1 -> 20.2-unstable-2024-07-01
Date: Tue, 02 Jul 2024 17:13:40 +0000
Message-ID: <323803.rc1662896467@nixpkgs.nixlore.dev>
In-Reply-To: <323803.rc1662700383@nixpkgs.nixlore.dev>
References: <323803@nixpkgs.nixlore.dev> <323803.rc1662700383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323803#discussion_r1662896467
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/marwaita/package.nix b/pkgs/by-name/ma/marwaita/package.nix
> @@ -10,13 +10,13 @@
>  
>  stdenvNoCC.mkDerivation rec {
>    pname = "marwaita";
> -  version = "20.1";
> +  version = "20.2-unstable-2024-07-01";

I am including some fixes that were added upstream just after the tags were created. The released versions in pling include them.
