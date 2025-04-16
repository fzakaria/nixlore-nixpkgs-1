From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] khal: 0.11.3 -> 0.13.0
Date: Wed, 16 Apr 2025 07:21:29 +0000
Message-ID: <397896.rc2046252305@nixpkgs.nixlore.dev>
In-Reply-To: <397896.rc2045772626@nixpkgs.nixlore.dev>
References: <397896@nixpkgs.nixlore.dev> <397896.rc2045772626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397896#discussion_r2046252305
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kh/khal/package.nix b/pkgs/by-name/kh/khal/package.nix
> @@ -31,20 +31,16 @@ let
>  in
>  python.pkgs.buildPythonApplication rec {
>    pname = "khal";
> -  version = "0.11.3";
> +  version = "0.11.4";

Thanks for the notice!
